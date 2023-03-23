From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: remove pinned stdenv workaround
Date: Thu, 23 Mar 2023 09:05:16 +0000
Message-ID: <222072.c1480827074@nixpkgs.nixlore.dev>
In-Reply-To: <222072@nixpkgs.nixlore.dev>
References: <222072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222072#issuecomment-1480827074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect there may be issues with `nixpkgs-review` around confusing platforms?  For me `nixpkgs-review wip` won't even detect any rebuild and will do nothing if used on a change like this PR.
> No diff detected, stopping review...
