From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang16Stdenv: init
Date: Sun, 28 May 2023 15:06:56 +0000
Message-ID: <231269.c1566168988@nixpkgs.nixlore.dev>
In-Reply-To: <231269@nixpkgs.nixlore.dev>
References: <231269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231269#issuecomment-1566168988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I put the comment on different PR than I intended 🤦🏽 but it's yours again anyway.

The approach
```nix
# these are for convenience, not for backward compat and shouldn't expire
```
really feels unusual here to me, but I don't feel strongly either way.
