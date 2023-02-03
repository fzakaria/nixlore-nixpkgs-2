From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uasm: 2.55 -> 2.56.2
Date: Fri, 03 Feb 2023 21:17:26 +0000
Message-ID: <209479.c1416412081@nixpkgs.nixlore.dev>
In-Reply-To: <209479@nixpkgs.nixlore.dev>
References: <209479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209479#issuecomment-1416412081
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi I just rebased and it works fine for me. Just to make sure I will also trigger a build of `_7zz` in OfBorg.

@ofborg build _7zz.

Result of `nixpkgs-review pr 209479` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- _7zz
- uasm
