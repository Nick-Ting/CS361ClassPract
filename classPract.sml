fun double(x) = 2*x;

fun min(x: int, y: int) = 
if(x < y)
then x
else y;

fun fib(n) = 
if n = 0 orelse n = 1
then n
else if n < 0
then raise Fail "fib requires a non-negative integer"
else fib(n-1) + fib(n-2);

fun sum(n: int) = 
if n = 0 
then 0
else n + sum(n-1);


fun f(x) = if x = 0 then 1 else 5;

datatype 'a BinaryTree = btempty
| bt of 'a * 'a BinaryTree * 'a BinaryTree;

val t1 = bt(1, btempty, btempty);

val t2 = bt(2, bt(3, btempty, btempty), bt(4, btempty, btempty));