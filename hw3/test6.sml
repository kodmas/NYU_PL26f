(* test6.sml -- run with:  sml test6.sml   (keep it in the same folder as hw3q6.sml) *)
use "hw3q6.sml";

fun check name actual expected =
  print ((if actual = expected then "PASS  " else "FAIL  ") ^ name ^ "\n");
fun raises name f =
  (f (); print ("FAIL  " ^ name ^ " (no exception)\n"))
  handle _ => print ("PASS  " ^ name ^ "\n");

(* ---------- int version ---------- *)
val c0 = CSList.empty 3;
val c1 = CSList.insert (1, c0);
val c2 = CSList.insert (2, c1);
val c3 = CSList.insert (3, c2);
val c4 = CSList.insert (4, c3);
val c5 = CSList.insert (5, c4);
val (r1, c6) = CSList.remove c5;
val (r2, c7) = CSList.remove c6;
val (r3, c8) = CSList.remove c7;
val c9 = CSList.skip c8;
check "assignment example: removed values" [r1, r2, r3] [3, 4, 5];
check "assignment example: state after inserts" c5 (2, [[1,4],[2,5],[3]]);
check "assignment example: final state after skip" c9 (0, [[1],[2],[]]);

(* sorted insertion, size 1 *)
val one = CSList.insert (4, CSList.insert (9, CSList.insert (6, CSList.empty 1)));
check "size 1 keeps one sorted list" one (0, [[4,6,9]]);

(* wrap-around and duplicates *)
val d = CSList.insert (2, CSList.insert (2, CSList.insert (2, CSList.empty 2)));
check "duplicates, size 2" d (1, [[2,2],[2]]);

(* isEmpty reports on the current list, then advances *)
check "isEmpty on a fresh list" (CSList.isEmpty (CSList.empty 2)) (true, (1, [[],[]]));
check "isEmpty on a non-empty current list" (CSList.isEmpty c5) (false, (0, [[1,4],[2,5],[3]]));

(* skip wraps around *)
check "skip wraps" (CSList.skip (CSList.skip (CSList.empty 2))) (0, [[],[]]);

(* exceptions *)
raises "remove from an empty current list" (fn () => CSList.remove (CSList.empty 2));
raises "operation on size 0" (fn () => CSList.insert (1, CSList.empty 0));
raises "negative size" (fn () => CSList.empty ~1);

(* ---------- functor version ---------- *)
structure String : TOTALORDER =
  struct
    type element = string ;
    fun lt (x, y) =
      let
        fun lower nil = nil | lower (c :: cs) = (Char.toLower c) :: lower cs;
      in
        implode (lower (explode x)) < implode (lower (explode y))
      end ;
  end ;
structure SCL = MakeCSList(String);

val s1 = SCL.insert ("Hello world", SCL.empty 4);
val s2 = SCL.insert ("apple", s1);
val s3 = SCL.insert ("Zebra", SCL.insert ("banana", s2));
val s4 = SCL.insert ("cherry", s3);
check "string: case-insensitive order within a list"
      s4 (1, [["cherry","Hello world"],["apple"],["banana"],["Zebra"]]);
val (sr, s5) = SCL.remove s4;
check "string: remove from list 1" sr "apple";

structure RevInt : TOTALORDER = struct type element = int; fun lt (a : int, b : int) = a > b end;
structure RCL = MakeCSList(RevInt);
val r = RCL.insert (3, RCL.insert (9, RCL.insert (5, RCL.empty 1)));
check "reversed order: list is descending" r (0, [[9,5,3]]);
check "reversed order: 'largest' is the last = 3" (#1 (RCL.remove r)) 3;
raises "functor: remove from empty" (fn () => SCL.remove (SCL.empty 3));
