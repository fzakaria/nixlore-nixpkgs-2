From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] git: 2.29.2 -> 2.29.3 (CVE-2021-21300)
Date: Tue, 09 Mar 2021 19:47:30 +0000
Message-ID: <115600.c794366284@nixpkgs.nixlore.dev>
In-Reply-To: <115600@nixpkgs.nixlore.dev>
References: <115600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115600#issuecomment-794366284
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A gitMinimal -A git -A gitFull` succeeded and I ran a few manual tests so this should be good to go.
