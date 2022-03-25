From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Fri, 25 Mar 2022 05:08:50 +0000
Message-ID: <161158.c1078660144@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1078660144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think he meant in the future

Ok, can you answer [this](https://github.com/NixOS/nixpkgs/pull/165733#issuecomment-1078625187) then?

I rely on this "who uses this declaration" mechanism in all the other programming languages I code in (Haskell, ML, Rust, Coq, C/C++... and even in Verilog and Java) in order to avoid making mistakes like the one I made here (I'm assuming that @Artturin is referring to the mistake in this PR that #165733 fixes).  To make sure I don't make a mistake like this again I need to know how to get the compiler to find all uses of a declaration, but I don't know how to do that in nixlang.
