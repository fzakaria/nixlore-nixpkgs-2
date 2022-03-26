From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Sat, 26 Mar 2022 06:18:27 +0000
Message-ID: <165732.c1079618176@nixpkgs.nixlore.dev>
In-Reply-To: <165732@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#issuecomment-1079618176
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this was quite fast.  I'd expect that most of porting work [would be C++ stuff](https://gcc.gnu.org/gcc-11/porting_to.html).  I'll hope that it will go fine enough to go through the usual staging route, without a dedicated jobset.  It's not so new, so patches for anything important should be easy to find.
