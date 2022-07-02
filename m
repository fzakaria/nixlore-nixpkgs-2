From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update nginx
Date: Sat, 02 Jul 2022 11:51:41 +0000
Message-ID: <179055.c1172885736@nixpkgs.nixlore.dev>
In-Reply-To: <179055@nixpkgs.nixlore.dev>
References: <179055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179055#issuecomment-1172885736
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm ofborg didn't ping the maintainers

`nix eval "nixpkgs#nginx.meta.maintainers" --json | jq '.[] | .github'`
