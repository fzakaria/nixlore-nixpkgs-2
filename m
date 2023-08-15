From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberation_ttf_v2: 2.1.0 -> 2.1.5
Date: Tue, 15 Aug 2023 13:43:11 +0000
Message-ID: <248865.c1678955580@nixpkgs.nixlore.dev>
In-Reply-To: <248865@nixpkgs.nixlore.dev>
References: <248865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248865#issuecomment-1678955580
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke `liberation-fonts-v1`, and by extension libreoffice.

Could we catch something like this already before merging? It was fixed quite quickly by #249059, but that fix hasn't propagated to `nixos-unstable`, yet.
