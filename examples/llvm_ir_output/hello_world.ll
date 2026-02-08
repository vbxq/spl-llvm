; SPL -> LLVM IR (compiled by Aelys SPL compiler)

; --- Character globals ---
@Romeo = global i64 0
@Romeo_stack = global [256 x i64] zeroinitializer
@Romeo_sp = global i64 0
@Juliet = global i64 0
@Juliet_stack = global [256 x i64] zeroinitializer
@Juliet_sp = global i64 0
@Ophelia = global i64 0
@Ophelia_stack = global [256 x i64] zeroinitializer
@Ophelia_sp = global i64 0
@Hamlet = global i64 0
@Hamlet_stack = global [256 x i64] zeroinitializer
@Hamlet_sp = global i64 0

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
  ; hamlet speaks
  %t0 = add i64 0, -64
  store i64 %t0, i64* @Romeo
  %t1 = add i64 0, 8
  %t2 = load i64, i64* @Romeo
  %t3 = sub i64 %t1, %t2
  store i64 %t3, i64* @Romeo
  %t4 = load i64, i64* @Romeo
  %t5 = trunc i64 %t4 to i32
  %t6 = call i32 @putchar(i32 %t5)
  %t7 = add i64 0, -128
  %t8 = add i64 0, 32
  %t9 = add i64 %t7, %t8
  store i64 %t9, i64* @Romeo
  %t10 = add i64 0, 4
  %t11 = add i64 0, 1
  %t12 = add i64 %t10, %t11
  %t13 = load i64, i64* @Romeo
  %t14 = sub i64 %t12, %t13
  store i64 %t14, i64* @Romeo
  %t15 = load i64, i64* @Romeo
  %t16 = trunc i64 %t15 to i32
  %t17 = call i32 @putchar(i32 %t16)
  %t18 = load i64, i64* @Romeo
  %t19 = add i64 0, 8
  %t20 = add i64 0, 1
  %t21 = sub i64 %t19, %t20
  %t22 = add i64 %t18, %t21
  store i64 %t22, i64* @Romeo
  %t23 = load i64, i64* @Romeo
  %t24 = trunc i64 %t23 to i32
  %t25 = call i32 @putchar(i32 %t24)
  %t26 = load i64, i64* @Romeo
  %t27 = trunc i64 %t26 to i32
  %t28 = call i32 @putchar(i32 %t27)
  ; exit romeo
  br label %act1_scene2

act1_scene2:
  ; enter
  ; hamlet speaks
  %t29 = load i64, i64* @Romeo
  %t30 = add i64 0, 1
  %t31 = add i64 %t29, %t30
  %t32 = add i64 0, 2
  %t33 = add i64 %t31, %t32
  store i64 %t33, i64* @Juliet
  %t34 = load i64, i64* @Juliet
  %t35 = trunc i64 %t34 to i32
  %t36 = call i32 @putchar(i32 %t35)
  ; exit juliet
  br label %act1_scene3

act1_scene3:
  ; enter
  ; hamlet speaks
  %t37 = add i64 0, 4
  %t38 = add i64 0, 8
  %t39 = mul i64 %t37, %t38
  store i64 %t39, i64* @Ophelia
  %t40 = load i64, i64* @Ophelia
  %t41 = trunc i64 %t40 to i32
  %t42 = call i32 @putchar(i32 %t41)
  %t43 = add i64 0, 8
  %t44 = add i64 0, 1
  %t45 = add i64 0, 2
  %t46 = add i64 %t44, %t45
  %t47 = mul i64 %t43, %t46
  store i64 %t47, i64* @Ophelia
  %t48 = load i64, i64* @Juliet
  %t49 = load i64, i64* @Ophelia
  %t50 = sub i64 %t48, %t49
  store i64 %t50, i64* @Ophelia
  %t51 = load i64, i64* @Ophelia
  %t52 = trunc i64 %t51 to i32
  %t53 = call i32 @putchar(i32 %t52)
  ; exeunt
; === Act 2 ===
  br label %act2_scene1

act2_scene1:
  ; enter
  ; romeo speaks
  %t54 = load i64, i64* @Juliet
  %t55 = trunc i64 %t54 to i32
  %t56 = call i32 @putchar(i32 %t55)
  %t57 = load i64, i64* @Juliet
  %t58 = add i64 0, 4
  %t59 = add i64 0, 1
  %t60 = sub i64 %t58, %t59
  %t61 = add i64 %t57, %t60
  store i64 %t61, i64* @Juliet
  %t62 = load i64, i64* @Juliet
  %t63 = trunc i64 %t62 to i32
  %t64 = call i32 @putchar(i32 %t63)
  ; juliet speaks
  %t65 = load i64, i64* @Romeo
  %t66 = trunc i64 %t65 to i32
  %t67 = call i32 @putchar(i32 %t66)
  %t68 = load i64, i64* @Hamlet
  store i64 %t68, i64* @Romeo
  %t69 = add i64 0, 2
  %t70 = add i64 0, -4
  %t71 = sub i64 %t69, %t70
  %t72 = mul i64 %t71, %t71
  %t73 = add i64 0, -4
  %t74 = mul i64 %t73, %t73
  %t75 = mul i64 %t74, %t73
  %t76 = sub i64 %t72, %t75
  store i64 %t76, i64* @Romeo
  %t77 = load i64, i64* @Romeo
  %t78 = trunc i64 %t77 to i32
  %t79 = call i32 @putchar(i32 %t78)
  ; exit romeo
  br label %act2_scene2

act2_scene2:
  ; enter
  ; juliet speaks
  %t80 = load i64, i64* @Romeo
  %t81 = add i64 0, 4
  %t82 = add i64 0, -1
  %t83 = add i64 %t81, %t82
  %t84 = sdiv i64 %t80, %t83
  store i64 %t84, i64* @Ophelia
  %t85 = load i64, i64* @Ophelia
  %t86 = trunc i64 %t85 to i32
  %t87 = call i32 @putchar(i32 %t86)
  ; ophelia speaks
  %t88 = load i64, i64* @Romeo
  %t89 = add i64 0, 1
  %t90 = add i64 0, -4
  %t91 = sub i64 %t89, %t90
  %t92 = mul i64 %t91, 2
  %t93 = sdiv i64 %t88, %t92
  store i64 %t93, i64* @Juliet
  %t94 = load i64, i64* @Juliet
  %t95 = trunc i64 %t94 to i32
  %t96 = call i32 @putchar(i32 %t95)
  ; exeunt
  br label %program_end

program_end:
  ret i32 0
}
