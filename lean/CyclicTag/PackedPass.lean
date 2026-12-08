import CyclicTag.PassFactors
import CyclicTag.FastHalt

namespace CyclicTag.PackedPass

open FastHalt (unpack)

/-- A word stored least significant bit first, with its length to retain trailing zeroes. -/
structure Bits where
  len : Nat
  val : Nat
  deriving DecidableEq, Repr

def encode : Word → Nat
  | [] => 0
  | b :: w => b.toNat + 2 * encode w

def pack (w : Word) : Bits := ⟨w.length, encode w⟩

def Bits.join (a b : Bits) : Bits :=
  ⟨a.len+b.len, a.val + (b.val <<< a.len)⟩

theorem encode_append (a b : Word) : encode (a ++ b) = encode a + 2^a.length * encode b := by
  induction a with
  | nil => simp [encode]
  | cons x a ih =>
    simp [encode, ih, Nat.pow_succ, Nat.mul_add, Nat.add_assoc, Nat.mul_comm, Nat.mul_assoc]

theorem pack_append (a b : Word) : pack (a ++ b) = (pack a).join (pack b) := by
  simp [pack, Bits.join, encode_append, Nat.shiftLeft_eq, Nat.mul_comm]

theorem encode_lt (w : Word) : encode w < 2 ^ w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    cases b <;> simp only [encode, Bool.toNat_false, Bool.toNat_true, List.length_cons, Nat.pow_succ] <;> omega

private theorem unpack_encode (w : Word) : unpack w.length (encode w) = w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change ((b.toNat + 2 * encode w) % 2 == 1) :: unpack w.length ((b.toNat + 2 * encode w) / 2) = b :: w
    have low : (b.toNat + 2 * encode w) % 2 = b.toNat := by cases b <;> simp
    have high : (b.toNat + 2 * encode w) / 2 = encode w := by cases b <;> simp [Nat.add_mul_div_left]
    rw [low, high, ih]
    cases b <;> rfl

/-- Replay the small remainder at the end of a pass using the ordinary semantics. -/
def leaf (p : Program) (i n x : Nat) : Bits :=
  let out := sweep p i (unpack n x)
  pack out.word

abbrev Table := Nat → Nat → Bits

def ValidTable (p : Program) (table : Table) : Prop :=
  ∀ (i : Fin p.length) (x : Fin 256), table i x = leaf p i 8 x

/-- Divide the word into contiguous pieces and evaluate full bytes with a checked table. -/
def transform (p : Program) (table : Table) : Nat → Nat → Nat → Nat → Bits
  | 0, n, x, i =>
    if n = 8 ∧ x < 256 ∧ i < p.length then table i x else leaf p i n x
  | h+1, n, x, i =>
    let width := 2^(h+3)
    if n ≤ width then transform p table h n x i else
    let a := transform p table h width (x % (1 <<< width)) i
    let b := transform p table h (n-width) (x >>> width) ((i + width) % p.length)
    a.join b

private theorem transform_correct (p : Program) (table : Table) (ok : ValidTable p table)
    (h : Nat) (w : Word) (i : Nat) (hi : i < p.length) (bound : w.length ≤ 2^(h+3)) :
    transform p table h w.length (encode w) i =
      pack (sweep p i w).word := by
  induction h generalizing i w with
  | zero =>
    simp only [transform]
    split
    next cond =>
      obtain ⟨len, hx, hi⟩ := cond
      rw [ok ⟨i, hi⟩ ⟨encode w, hx⟩]
      simp only [leaf, ← len, unpack_encode]
    next => simp [leaf, unpack_encode]
  | succ h ih =>
    by_cases small : w.length ≤ 2 ^ (h+3)
    · simpa only [transform, ite_eq_left small] using ih w i hi small
    · let u := w.take (2^(h+3))
      let v := w.drop (2^(h+3))
      have join : u ++ v = w := List.take_append_drop _ _
      have hu : u.length = 2^(h+3) := by simp [u, Nat.min_eq_left (Nat.le_of_not_ge small)]
      have hv : v.length = w.length - 2^(h+3) := by simp [v]
      have hv' : v.length ≤ 2^(h+3) := by rw [hv]; rw [Nat.pow_succ] at bound; omega
      have split : encode w = encode u + 2^u.length * encode v := join ▸ encode_append u v
      have left : encode w % 2^(2^(h+3)) = encode u := by
        rw [split, ← hu, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (encode_lt u)]
      have right : encode w / 2^(2^(h+3)) = encode v := by
        rw [split, ← hu, Nat.add_mul_div_left _ _ (Nat.two_pow_pos _), Nat.div_eq_of_lt (encode_lt u), Nat.zero_add]
      rw [transform, ite_eq_right small]
      simp only [Nat.shiftLeft_eq, Nat.one_mul, Nat.shiftRight_eq_div_pow, left, right, ← hv]
      have hleft := ih u i hi (by omega)
      rw [hu] at hleft
      have hphase := sweep_phase p i hi u
      rw [hu] at hphase
      rw [hleft, ← hphase, ih v _ (sweep_phase_lt p (by omega) i hi u) hv']
      have sw : sweep p i w =
          ⟨(sweep p i u).word ++ (sweep p (sweep p i u).phase v).word,
           (sweep p (sweep p i u).phase v).phase⟩ := join ▸ sweep_append p i u v
      rw [sw, pack_append]

structure Frame where
  queue : Bits
  phase : Nat
  time : Nat
  deriving DecidableEq, Repr

def advance (p : Program) (table : Table) (h : Nat) (f : Frame) : Frame :=
  let out := transform p table h f.queue.len f.queue.val f.phase
  ⟨out, (f.phase + f.queue.len) % p.length, f.time + f.queue.len⟩

/-- The checkpoint agrees with the bit-level run from its specified starting state. -/
def Represents (p : Program) (start : State) (f : Frame) : Prop :=
  let s := run p f.time start
  f.queue = pack s.word ∧ f.phase = s.phase

theorem advance_correct (p : Program) (table : Table) (ok : ValidTable p table)
    (h : Nat) (f : Frame) (start : State) (valid : Represents p start f)
    (hi : f.phase < p.length) (bound : f.queue.len ≤ 2^(h+3)) : Represents p start (advance p table h f) := by
  let s := run p f.time start
  change f.queue = pack s.word ∧ f.phase = s.phase at valid
  obtain ⟨hbits, hphase⟩ := valid
  have hlen : f.queue.len = s.word.length := congrArg Bits.len hbits
  have hval : f.queue.val = encode s.word := congrArg Bits.val hbits
  rw [hlen] at bound
  rw [hphase] at hi
  simp only [advance, Represents, hlen, hval, hphase, transform_correct p table ok h s.word s.phase hi bound,
    run_add]
  change _ = pack (run p s.word.length s).word ∧ _ = (run p s.word.length s).phase
  rw [run_sweep p s, sweep_phase p s.phase hi]
  exact ⟨rfl, rfl⟩

theorem checkpoint_length (p : Program) (start : State) (f : Frame)
    (valid : Represents p start f) : (run p f.time start).word.length = f.queue.len := by
  exact (congrArg Bits.len valid.1).symm

/-- An empty queue is absorbing, so a nonempty checkpoint rules out all earlier halts. -/
theorem survives_through (p : Program) (start : State) (f : Frame)
    (valid : Represents p start f) (positive : 0 < f.queue.len) :
    ∀ n, HaltsAt p start n → f.time < n := by
  intro n hn
  apply Nat.lt_of_not_ge
  intro h
  have split : n + (f.time-n) = f.time := by omega
  have empty : run p n start = ⟨[], (run p n start).phase⟩ := by
    cases hs : run p n start with
    | mk w i =>
      have hw := hn.1
      rw [hs] at hw
      cases hw
      rfl
  have later : (run p f.time start).word = [] := by
    rw [← split, run_add, empty, run_empty]
  have hv := valid.1
  change f.queue = pack (run p f.time start).word at hv
  rw [later] at hv
  have := congrArg Bits.len hv
  change f.queue.len = 0 at this
  omega

end CyclicTag.PackedPass
