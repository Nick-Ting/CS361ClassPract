use "classPract.sml";

fun assertEqual name actual expected =
    if actual = expected then
        print ("PASS: " ^ name ^ "\n")
    else
        raise Fail ("FAIL: " ^ name);

(* double: 3 tests *)
val () = assertEqual "double(0)" (double 0) 0;
val () = assertEqual "double(4)" (double 4) 8;
val () = assertEqual "double(-3)" (double ~3) ~6;

(* min: 3 tests *)
val () = assertEqual "min(2, 7)" (min(2, 7)) 2;
val () = assertEqual "min(9, 3)" (min(9, 3)) 3;
val () = assertEqual "min(5, 5)" (min(5, 5)) 5;

(* fib: 3 tests *)
val () = assertEqual "fib(0)" (fib 0) 0;
val () = assertEqual "fib(1)" (fib 1) 1;
val () = assertEqual "fib(7)" (fib 7) 13;

(* sum: 3 tests *)
val () = assertEqual "sum(0)" (sum 0) 0;
val () = assertEqual "sum(5)" (sum 5) 15;
val () = assertEqual "sum(10)" (sum 10) 55;

(* f: 3 tests *)
val () = assertEqual "f(0)" (f 0) 1;
val () = assertEqual "f(1)" (f 1) 5;
val () = assertEqual "f(-2)" (f ~2) 5;

(* map f: 3 tests *)
val () = assertEqual "map f [1, 2, 4]" (map f [1, 2, 4]) [5, 5, 5];
val () = assertEqual "map f [0, 1]" (map f [0, 1]) [1, 5];
val () = assertEqual "map f []" (map f []) [];

(* BinaryTree: 3 tests *)
val () = assertEqual "empty tree" btempty btempty;
val () = assertEqual "leaf tree" (bt(1, btempty, btempty))
    (bt(1, btempty, btempty));
val () = assertEqual "tree left/right values" t2
    (bt(2, bt(3, btempty, btempty), bt(4, btempty, btempty)));
