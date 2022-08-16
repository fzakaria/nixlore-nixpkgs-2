From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Tue, 16 Aug 2022 22:27:21 +0000
Message-ID: <184550.c1217233401@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#issuecomment-1217233401
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 184550 -c commit` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- msieve
- python310Packages.egcd
- python39Packages.egcd
- rsactftool
- yafu
- ysieve
- ytools

It failed when merging into master, due to broken dependencies
LGTM
