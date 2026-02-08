; SPL -> LLVM IR (compiled by Aelys SPL compiler)

; --- Character globals ---
@Othello = global i64 0
@Othello_stack = global [256 x i64] zeroinitializer
@Othello_sp = global i64 0
@Lady_Macbeth = global i64 0
@Lady_Macbeth_stack = global [256 x i64] zeroinitializer
@Lady_Macbeth_sp = global i64 0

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
  ; othello speaks
  %t0 = add i64 0, 0
  store i64 %t0, i64* @Lady_Macbeth
  br label %act1_scene2

act1_scene2:
  ; lady macbeth speaks
  %t1 = call i32 @getchar()
  %t2 = sext i32 %t1 to i64
  store i64 %t2, i64* @Othello
  %t3 = load i64, i64* @Othello
  %t4 = load i64, i64* @Othello_sp
  %t5 = getelementptr [256 x i64], [256 x i64]* @Othello_stack, i64 0, i64 %t4
  store i64 %t3, i64* %t5
  %t6 = add i64 %t4, 1
  store i64 %t6, i64* @Othello_sp
  ; othello speaks
  %t7 = load i64, i64* @Lady_Macbeth
  %t8 = add i64 0, 1
  %t9 = add i64 %t7, %t8
  store i64 %t9, i64* @Lady_Macbeth
  %t10 = load i64, i64* @Othello
  %t11 = add i64 0, -1
  %t12 = icmp eq i64 %t10, %t11
  store i1 %t12, i1* @global_bool
  ; lady macbeth speaks
  %t13 = load i1, i1* @global_bool
  br i1 %t13, label %if_end_1, label %if_then_0
if_then_0:
  br label %act1_scene2
if_end_1:
  %t14 = load i64, i64* @Othello_sp
  %t19 = icmp eq i64 %t14, 0
  %t20 = add i64 0, 1
  %t15 = select i1 %t19, i64 %t20, i64 %t14
  %t16 = sub i64 %t15, 1
  store i64 %t16, i64* @Othello_sp
  %t17 = getelementptr [256 x i64], [256 x i64]* @Othello_stack, i64 0, i64 %t16
  %t18 = load i64, i64* %t17
  store i64 %t18, i64* @Othello
  ; othello speaks
  %t21 = load i64, i64* @Lady_Macbeth
  %t22 = add i64 0, 1
  %t23 = sub i64 %t21, %t22
  store i64 %t23, i64* @Lady_Macbeth
  br label %act1_scene3

act1_scene3:
  ; lady macbeth speaks
  %t24 = load i64, i64* @Othello_sp
  %t29 = icmp eq i64 %t24, 0
  %t30 = add i64 0, 1
  %t25 = select i1 %t29, i64 %t30, i64 %t24
  %t26 = sub i64 %t25, 1
  store i64 %t26, i64* @Othello_sp
  %t27 = getelementptr [256 x i64], [256 x i64]* @Othello_stack, i64 0, i64 %t26
  %t28 = load i64, i64* %t27
  store i64 %t28, i64* @Othello
  %t31 = load i64, i64* @Othello
  %t32 = trunc i64 %t31 to i32
  %t33 = call i32 @putchar(i32 %t32)
  ; othello speaks
  %t34 = load i64, i64* @Lady_Macbeth
  %t35 = add i64 0, -1
  %t36 = add i64 %t34, %t35
  store i64 %t36, i64* @Lady_Macbeth
  %t37 = load i64, i64* @Lady_Macbeth
  %t38 = add i64 0, 0
  %t39 = icmp sgt i64 %t37, %t38
  store i1 %t39, i1* @global_bool
  ; lady macbeth speaks
  %t40 = load i1, i1* @global_bool
  br i1 %t40, label %if_then_2, label %if_end_3
if_then_2:
  br label %act1_scene3
if_end_3:
  br label %act1_scene4

act1_scene4:
  ; exeunt
  br label %program_end

program_end:
  ret i32 0
}
