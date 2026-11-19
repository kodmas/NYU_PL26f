fun test1 xs y = map (fn x => (y, x)) xs;

fun test2 (a, f) xs = f a :: xs;

fun test3 f [] = ([], [])
    | test3 f (x :: xs) =
      case f x of
          SOME y => ([y], xs)
        | NONE   => ([], x :: xs);

fun test4 a [] f = (a, []) 
    | test4 a (x::xs) f = (a, [f x]);

fun test5 f [[]] [] = []
    | test5 f (l::ls) (x::xs) = f (x::l)::xs;

datatype ('a,'b) tree = Leaf of 'b
                      | Node of ('a,'b) tree * 'a * ('a,'b) tree;
                      
fun test6 (Leaf b) f g = Leaf (f b)
  | test6 (Node (l, a, r)) f g = Node (test6 l f g, g a, test6 r f g);
