; SPL -> LLVM IR (compiled by Aelys SPL compiler)

; --- Character globals ---
@Romeo = global i64 0
@Romeo_stack = global [256 x i64] zeroinitializer
@Romeo_sp = global i64 0
@Juliet = global i64 0
@Juliet_stack = global [256 x i64] zeroinitializer
@Juliet_sp = global i64 0
@Hamlet = global i64 0
@Hamlet_stack = global [256 x i64] zeroinitializer
@Hamlet_sp = global i64 0
@The_Ghost = global i64 0
@The_Ghost_stack = global [256 x i64] zeroinitializer
@The_Ghost_sp = global i64 0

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
  ; the ghost speaks
  %t0 = load i64, i64* @Juliet
  %t1 = mul i64 %t0, %t0
  %t2 = add i64 0, 2
  %t3 = sub i64 %t1, %t2
  store i64 %t3, i64* @Juliet
  %t4 = load i64, i64* @Juliet
  %t5 = trunc i64 %t4 to i32
  %t6 = call i32 @putchar(i32 %t5)
  ; juliet speaks
  %t7 = alloca i64
  %t8 = call i32 (i8*, ...) @scanf(i8* getelementptr ([5 x i8], [5 x i8]* @fmt_scan, i64 0, i64 0), i64* %t7)
  %t9 = load i64, i64* %t7
  store i64 %t9, i64* @The_Ghost
  ; exit the ghost
  ; enter
  ; juliet speaks
  %t10 = add i64 0, 2
  store i64 %t10, i64* @Romeo
; === Act 2 ===
  br label %act2_scene1

act2_scene1:
  ; juliet speaks
  %t11 = load i64, i64* @Romeo
  %t12 = load i64, i64* @The_Ghost
  %t13 = icmp sgt i64 %t11, %t12
  store i1 %t13, i1* @global_bool
  ; romeo speaks
  %t14 = load i1, i1* @global_bool
  br i1 %t14, label %if_then_0, label %if_end_1
if_then_0:
  br label %act2_scene5
if_end_1:
  ; exit romeo
  ; enter
  ; juliet speaks
  %t15 = load i64, i64* @Romeo
  %t16 = call i64 @spl_sqrt(i64 %t15)
  store i64 %t16, i64* @Hamlet
  ; hamlet speaks
  %t17 = add i64 0, 2
  store i64 %t17, i64* @Juliet
  br label %act2_scene2

act2_scene2:
  ; juliet speaks
  %t18 = load i64, i64* @Juliet
  %t19 = load i64, i64* @Hamlet
  %t20 = icmp sgt i64 %t18, %t19
  store i1 %t20, i1* @global_bool
  ; hamlet speaks
  %t21 = load i1, i1* @global_bool
  br i1 %t21, label %if_then_2, label %if_end_3
if_then_2:
  br label %act2_scene3
if_end_3:
  ; juliet speaks
  %t22 = load i64, i64* @Romeo
  %t23 = load i64, i64* @Juliet
  %t24 = srem i64 %t22, %t23
  %t25 = add i64 0, 0
  %t26 = icmp eq i64 %t24, %t25
  store i1 %t26, i1* @global_bool
  ; hamlet speaks
  %t27 = load i1, i1* @global_bool
  br i1 %t27, label %if_then_4, label %if_end_5
if_then_4:
  br label %act2_scene4
if_end_5:
  %t28 = load i64, i64* @Juliet
  %t29 = add i64 0, 1
  %t30 = add i64 %t28, %t29
  store i64 %t30, i64* @Juliet
  ; juliet speaks
  br label %act2_scene2
act2_scene3:
  ; exit hamlet
  ; enter
  ; juliet speaks
  %t31 = load i64, i64* @Romeo
  %t32 = call i32 (i8*, ...) @printf(i8* getelementptr ([5 x i8], [5 x i8]* @fmt_int, i64 0, i64 0), i64 %t31)
  ; exit juliet
  ; enter
  ; romeo speaks
  %t33 = add i64 0, 0
  %t34 = add i64 0, -8
  %t35 = add i64 0, -2
  %t36 = add i64 %t34, %t35
  %t37 = sub i64 %t33, %t36
  store i64 %t37, i64* @Hamlet
  %t38 = load i64, i64* @Hamlet
  %t39 = trunc i64 %t38 to i32
  %t40 = call i32 @putchar(i32 %t39)
  ; exit romeo
  ; enter
  br label %act2_scene4

act2_scene4:
  ; exit hamlet
  ; enter
  ; juliet speaks
  %t41 = load i64, i64* @Romeo
  %t42 = add i64 0, 1
  %t43 = add i64 %t41, %t42
  store i64 %t43, i64* @Romeo
  br label %act2_scene1
act2_scene5:
  ; exeunt
  br label %program_end

program_end:
  ret i32 0
}
