From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ambiguous choice of setup hooks document location
Date: Thu, 13 Oct 2022 13:50:59 +0000
Message-ID: <195759.c1277648361@nixpkgs.nixlore.dev>
In-Reply-To: <195759@nixpkgs.nixlore.dev>
References: <195759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195759#issuecomment-1277648361
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should contributors choose between them?

In the new setup:

> 1. [6.7. Package setup hooks (ssec-setup-hooks)](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks)

`stdenv` built-in hooks

> 2. [Chapter 16. Hooks reference (chap-hooks)](https://nixos.org/manual/nixpkgs/unstable/#chap-hooks)

Hooks you can add yourself.
