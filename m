From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.audiofile failes to compile
Date: Thu, 07 Jan 2021 02:46:33 +0000
Message-ID: <103215.c755847835@nixpkgs.nixlore.dev>
In-Reply-To: <103215@nixpkgs.nixlore.dev>
References: <103215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-755847835
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. The fix for this one here is probably not directly applicable to a
cmake project. Weird that someone got into that mess using cmake.

On Thu, Jan 7, 2021, 3:22 AM spease <notifications@github.com> wrote:

> This looks like the same error I'm getting in #108534
> <https://github.com/NixOS/nixpkgs/issues/108534> , is this the best
> solution for this at this point? Unfortunately what I'm trying to build is
> based on cmake rather than make, so I don't know if this will be directly
> applicable.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-755552533>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXBGY5GDNW3X2P3WCGLSYS2AFANCNFSM4TPO7B4A>
> .
>
