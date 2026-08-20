(*
  RUN: %oberon -I "%S%{pathsep}%inc" -L "%S%{pathsep}%lib" -l oberon -r %s
*)
MODULE Reals;

VAR x, y: LONGREAL;

BEGIN
   x := 1.5+2;
   x := 1.5+y;
   x := 1.5-2-3;
   x := 1.0E5+1;
   x := 1.5 + 2
END Reals.