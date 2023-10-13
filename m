From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: whois (on Darwin)
Date: Fri, 13 Oct 2023 07:14:13 +0000
Message-ID: <260552.c1761022508@nixpkgs.nixlore.dev>
In-Reply-To: <260552@nixpkgs.nixlore.dev>
References: <260552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260552#issuecomment-1761022508
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happened to me with the package `mkpasswd` on `x86_64-darwin`. The Hydra job is also failing: https://hydra.nixos.org/job/nixpkgs/trunk/mkpasswd.x86_64-darwin
