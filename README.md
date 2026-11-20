<p align="center">
  <img src="spl_banner.png" alt="SPL-LLVM Compiler Banner" />
</p>

<h1 align="center">SPL-LLVM</h1>
<p align="center">A Shakespeare Programming Language compiler targeting LLVM IR, written in <a href="https://github.com/vbxq/elyra">Elyra</a>.</p>

---

## What is this?

**SPL-LLVM** compiles programs written in the [Shakespeare Programming Language](https://en.wikipedia.org/wiki/Shakespeare_Programming_Language) into LLVM IR, then uses `clang` to produce native executables.

The entire compiler is written in **[Elyra](https://github.com/vbxq/elyra)**, my own programming language.

Yes, this is a compiler for an esoteric language, written in a homemade language, targeting LLVM, lmao.

> **Note:** GitHub doesn't recognize Elyra as a language yet, so the repo's language statistics won't show it. The entire codebase is `.elyra` files.


## Quick start

### Prerequisites

- [Elyra](https://github.com/vbxq/elyra) (the compiler's implementation language)
- [Clang](https://clang.llvm.org/) (for LLVM IR to native compilation)

### Compile an SPL program

```bash
elyra main.elyra examples/hello_world.spl
```

This produces `examples/hello_world.ll` (LLVM IR) and `examples/hello_world.exe` (native binary).

### Run it

```
./examples/hello_world.exe
Hello World!
```

## Examples

### Hello World

```spl
The Infamous Hello World Program.

Romeo, a young man with a remarkable patience.
Juliet, a likewise young woman of remarkable grace.
Ophelia, a remarkable woman much in dispute with Hamlet.
Hamlet, the flatterer of Andersen Insulting A/S.


                    Act I: Hamlet's insults and flattery.

                    Scene I: The insulting of Romeo.

[Enter Hamlet and Romeo]

Hamlet:
 You lying stupid fatherless big smelly half-witted coward!
 You are as stupid as the difference between a handsome rich brave
 hero and thyself! Speak your mind!

 You are as brave as the sum of your fat little stuffed misused dusty
 old rotten codpiece and a beautiful fair warm peaceful sunny summer's
 day. You are as healthy as the difference between the sum of the
 sweetest reddest rose and my father and yourself! Speak your mind!

 You are as cowardly as the sum of yourself and the difference
 between a big mighty proud kingdom and a horse. Speak your mind.

 Speak your mind!

[Exit Romeo]

                    Scene II: The praising of Juliet.

[Enter Juliet]

Hamlet:
 Thou art as sweet as the sum of the sum of Romeo and his horse and his
 black cat! Speak thy mind!

[Exit Juliet]

                    Scene III: The praising of Ophelia.

[Enter Ophelia]

Hamlet:
 Thou art as lovely as the product of a large rural town and my amazing
 bottomless embroidered purse. Speak thy mind!

 Thou art as loving as the product of the bluest clearest sweetest sky
 and the sum of a squirrel and a white horse. Thou art as beautiful as
 the difference between Juliet and thyself. Speak thy mind!

[Exeunt Ophelia and Hamlet]


                    Act II: Behind Hamlet's back.

                    Scene I: Romeo and Juliet's conversation.

[Enter Romeo and Juliet]

Romeo:
 Speak your mind. You are as worried as the sum of yourself and the
 difference between my small smooth hamster and my nose. Speak your
 mind!

Juliet:
 Speak YOUR mind! You are as bad as Hamlet! You are as small as the
 difference between the square of the difference between my little pony
 and your big hairy hound and the cube of your sorry little
 codpiece. Speak your mind!

[Exit Romeo]

                    Scene II: Juliet and Ophelia's conversation.

[Enter Ophelia]

Juliet:
 Thou art as good as the quotient between Romeo and the sum of a small
 furry animal and a leech. Speak your mind!

Ophelia:
 Thou art as disgusting as the quotient between Romeo and twice the
 difference between a mistletoe and an oozing infected blister! Speak
 your mind!

[Exeunt]
```

Output: `Hello World!`

<p align="center">
  <img src="ascii_banner.jpg" alt="ASCII Banner" />
  <!-- image source : https://www.instructables.com Simple-Addition-Program-in-Shakespeare-Programming/ -->
</p>
