From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3backer: 1.6.3 -> 2.0.2
Date: Sun, 12 Feb 2023 12:08:56 +0000
Message-ID: <215928.c1427016868@nixpkgs.nixlore.dev>
In-Reply-To: <215928@nixpkgs.nixlore.dev>
References: <215928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215928#issuecomment-1427016868
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#pkgsStatic.s3backer` fails as:
> configure: error: required library libcurl missing
