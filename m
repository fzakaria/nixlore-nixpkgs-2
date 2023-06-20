From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Tue, 20 Jun 2023 23:05:02 +0000
Message-ID: <165836.c1599694894@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1599694894
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> autotools won't accept this `elf` is not an OS that works with Kernel `none` to their knowledge.

This is true for nixpkgs as well after #235230.
