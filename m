From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging requests: Jupyter Book
Date: Wed, 04 Aug 2021 17:14:24 +0000
Message-ID: <132686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132686
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
"Jupyter Book is an open source project for building beautiful, publication-quality books and documents from computational material." 

**Metadata**

* homepage URL: https://jupyterbook.org/intro.html
* source URL: https://github.com/executablebooks/jupyter-book/
* license: bsd
* platforms: unix, linux, darwin

I've tried to package this myself, just to get a development shell working, but I think this is beyond me, in terms of complexity. [Here's my broken attempt at packaging it,](https://github.com/JonathanReeve/book-computational-literary-analysis/blob/57fa69938a2a0bfd55fdb7c03d0bd6e93973f290/jupyter-book.nix) and [here's a post on Discourse where I describe the errors I was getting](https://discourse.nixos.org/t/error-could-not-install-packages-due-to-an-oserror-errno-13-permission-denied-cmp-pyi/14316), and [here's a post on StackOverflow where I try to get help with packaging it](https://stackoverflow.com/questions/68515409/how-can-i-make-a-python-package-in-nixos?noredirect=1#comment121326466_68515409).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132686
