From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: add aarch64-darwin to sources
Date: Sat, 30 Jul 2022 23:26:25 +0000
Message-ID: <178711.c1200312172@nixpkgs.nixlore.dev>
In-Reply-To: <178711@nixpkgs.nixlore.dev>
References: <178711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178711#issuecomment-1200312172
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be fair, since I wrote the comment I changed my mind - using this PR, I didn't have to fetch/build any x86-specific derivations (except for scala-cli itself), so I didn't need x86's coreutils or anything like that - it was working pretty well, too. Happy either way :)
