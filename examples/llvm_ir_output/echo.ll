; SPL -> LLVM IR (compiled by Aelys SPL compiler)

; --- Character globals ---
@Romeo = global i64 0
@Romeo_stack = global [256 x i64] zeroinitializer
@Romeo_sp = global i64 0
@Juliet = global i64 0
@Juliet_stack = global [256 x i64] zeroinitializer
@Juliet_sp = global i64 0

@global_bool = global i1 false

; --- Format strings ---
@fmt_int = private constant [5 x i8] c"%lld\00"
@fmt_scan = private constant [5 x i8] c"%lld\00"

; --- External declarations ---
declare i32 @putchar(i32)
declare i32 @getchar()
declare i32 @printf(i8*, ...)
declare i32 @scanf(i8*, ...)
declare double @llvm.sqrt.f64(double)

; --- Helper functions ---
define i64 @spl_sqrt(i64 %n) {
  %f = sitofp i64 %n to double
  %s = call double @llvm.sqrt.f64(double %f)
  %r = fptosi double %s to i64
  ret i64 %r
}

define i64 @spl_factorial(i64 %n) {
entry:
  %cmp = icmp sle i64 %n, 1
  br i1 %cmp, label %base, label %recurse
base:
  ret i64 1
recurse:
  %n1 = sub i64 %n, 1
  %f = call i64 @spl_factorial(i64 %n1)
  %r = mul i64 %n, %f
  ret i64 %r
}

; --- Main ---
define i32 @main() {
entry:
  br label %act1_scene1

; === Act 1 ===
act1_scene1:
  ; enter
  ; romeo speaks
  %t0 = call i32 @getchar()
  %t1 = sext i32 %t0 to i64
  store i64 %t1, i64* @Juliet
  %t2 = load i64, i64* @Juliet
  %t3 = trunc i64 %t2 to i32
  %t4 = call i32 @putchar(i32 %t3)
  ; romeo speaks
  %t5 = alloca i64
  %t6 = call i32 (i8*, ...) @scanf(i8* getelementptr ([5 x i8], [5 x i8]* @fmt_scan, i64 0, i64 0), i64* %t5)
  %t7 = load i64, i64* %t5
  store i64 %t7, i64* @Juliet
  %t8 = load i64, i64* @Juliet
  %t9 = call i32 (i8*, ...) @printf(i8* getelementptr ([5 x i8], [5 x i8]* @fmt_int, i64 0, i64 0), i64 %t8)
  ; romeo speaks
  %t10 = call i32 @getchar()
  %t11 = sext i32 %t10 to i64
  store i64 %t11, i64* @Juliet
  %t12 = load i64, i64* @Juliet
  %t13 = trunc i64 %t12 to i32
  %t14 = call i32 @putchar(i32 %t13)
  ; exeunt
  br label %program_end

program_end:
  ret i32 0
}
