import CyclicTag.Semantics
namespace CyclicTag.OneHot

def block (width symbol : Nat) : Word := (List.range width).map (fun j => decide (j=symbol))
def encode (width : Nat) (w : List Nat) : Word := w.flatMap (block width)
def program (width : Nat) (q : Nat → List Nat) : Program :=
  (List.range width).map (fun i => encode width (q i)) ++ List.replicate (3*width) []

theorem block_length (width symbol : Nat) : (block width symbol).length = width := by simp [block]
theorem encode_length (width : Nat) (w : List Nat) : (encode width w).length = width*w.length := by
  induction w with
  | nil => simp [encode]
  | cons a w ih =>
    change (block width a ++ encode width w).length = width*(w.length+1)
    rw [List.length_append,block_length,ih,Nat.mul_add,Nat.mul_one]
    omega

theorem program_length (width : Nat) (q : Nat → List Nat) : (program width q).length = 4*width := by
  simp [program]
  omega

theorem length_sum (width : Nat) (q : Nat → List Nat) (indices : List Nat) :
    ((indices.map (fun i => encode width (q i))).map List.length).sum =
      width*((indices.map (fun i => (q i).length)).sum) := by
  induction indices with
  | nil => simp
  | cons a xs ih => simp only [List.map_cons,List.sum_cons,encode_length,ih,Nat.mul_add]

theorem program_bits (width : Nat) (q : Nat → List Nat) :
    ((program width q).map List.length).sum = width*((List.range width).map (fun i => (q i).length)).sum := by
  simp only [program,List.map_append,List.sum_append]
  have hz : ((List.replicate (3*width) ([] : Word)).map List.length).sum=0 := by simp
  rw [hz,Nat.add_zero]
  exact length_sum width q _
theorem size_of_counts (width : Nat) (q : Nat → List Nat) (w : List Nat)
    (initialCount outputCount : Nat) (hw : w.length=initialCount)
    (hp : ((List.range width).map (fun i => (q i).length)).sum=outputCount) :
    size (program width q) (encode width w) = width*initialCount+4*width+width*outputCount := by
  unfold size
  rw [encode_length,program_length,program_bits,hw,hp]
end CyclicTag.OneHot
