From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add missing removeAttrs builtin
Date: Wed, 19 Apr 2023 20:11:49 +0000
Message-ID: <227124.c1515318832@nixpkgs.nixlore.dev>
In-Reply-To: <227124@nixpkgs.nixlore.dev>
References: <227124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227124#issuecomment-1515318832
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an effort I started a while back to re-think the stdlib entirely, with a proper categorization effort. And reversed removeAttrs arguments: https://github.com/numtide/nix-stdlib/blob/main/src/types/attrs.nix#L21-L22
