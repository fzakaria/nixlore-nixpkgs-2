From: "beorn" <beorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Civet
Date: Sat, 04 Mar 2023 23:29:53 +0000
Message-ID: <219594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219594
X-GitHub-Login: beorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Civet is a programming language that compiles to [TypeScript](https://www.typescriptlang.org/) or [JavaScript](https://developer.mozilla.org/en-US/docs/Web/JavaScript), so you can [use existing tooling](https://civet.dev/integrations) but enable concise and powerful syntax. In addition to 99% JS/TS [compatibility](https://civet.dev/comparison), reasonable CoffeeScript compatibility, there are many features: see comprehensive examples on the [cheatsheet](https://civet.dev/cheatsheet). See also Civet's [design philosophy](https://civet.dev/philosophy).

**Metadata**

* homepage URL: https://civet.dev/
* source URL: https://github.com/DanielXMoore/Civet
* npm: https://www.npmjs.com/package/@danielx/civet
* license: MIT
* platforms: unix, linux, darwin/macos, windows

**Note**

Should probably make sure it is runnable as `civet` by adding `"@danielx/civet" = "civet"` to `main-programs.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219594
