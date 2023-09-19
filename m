From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 4.06c -> 4.08c
Date: Tue, 19 Sep 2023 18:26:13 +0000
Message-ID: <255005.c1726270158@nixpkgs.nixlore.dev>
In-Reply-To: <255005@nixpkgs.nixlore.dev>
References: <255005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255005#issuecomment-1726270158
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, I didn't notice the second `fetchFromGitHub` there -- updated! Only two commits were added in this repository since last update (added links in main post of this PR), both of which only affect PPC, so we probably don't have to do a lot of testing for the qemu part.
