(*
  RUN: %oberon -I "%S%{pathsep}%inc" -L "%S%{pathsep}%lib" -l oberon --run %s | filecheck %s
*)
MODULE Hexadecimals;
IMPORT Out;

CONST MIN16 = 8000H; (* -32768 *)
      MIN32 = 80000000H; (* -2147483648 *)
      MIN64 = 8000000000000000H; (* -9223372036854775808 *)

      MAX16 = 7FFFH; (* 32767 *)
      MAX32 = 7FFFFFFFH; (* 2147483647 *)
      MAX64 = 7FFFFFFFFFFFFFFFH; (* 9223372036854775807 *)

      NEG16 = 0FFFFH; (* -1 *)
      NEG32 = 0FFFFFFFFH; (* -1 *)
      NEG64 = 0FFFFFFFFFFFFFFFFH; (* -1 *)

BEGIN
    Out.Short(MIN16, 0); Out.Ln;
    Out.Int(MIN32, 0); Out.Ln;
    Out.Long(MIN64, 0); Out.Ln;

    Out.Short(MAX16, 0); Out.Ln;
    Out.Int(MAX32, 0); Out.Ln;
    Out.Long(MAX64, 0); Out.Ln;

    Out.Short(NEG16, 0); Out.Ln;
    Out.Int(NEG32, 0); Out.Ln;
    Out.Long(NEG64, 0); Out.Ln;
END Hexadecimals.
(*
    CHECK: -32768
    CHECK: -2147483648
    CHECK: -9223372036854775808
    CHECK: 32767
    CHECK: 2147483647
    CHECK: 9223372036854775807
    CHECK: -1
    CHECK: -1
    CHECK: -1
*)