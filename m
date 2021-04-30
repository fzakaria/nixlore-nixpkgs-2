From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 30 Apr 2021 10:58:39 +0000
Message-ID: <105026.c830015606@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-830015606
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that [today is the last day to merge into staging](https://discourse.nixos.org/t/21-05-release-schedule/12528) for 21.05 release.

Hopefully we don't have to cut things this close, but what timezone is this (or equivalently how long is left)?

I've been watching #111487 closely, since it replaces (and will conflict with) some parts of this branch, it also looks like it will be merged before the deadline. To get this merged, we could drop the llvm/clang changes. Does that seems reasonable?
