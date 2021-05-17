From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppArmadillo: fix darwin
Date: Mon, 17 May 2021 15:55:27 +0000
Message-ID: <123380.c842439403@nixpkgs.nixlore.dev>
In-Reply-To: <123380@nixpkgs.nixlore.dev>
References: <123380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123380#issuecomment-842439403
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm well calling `nixpkgs-review` didn't do much here, but `$ nix-build -A rPackages.RcppArmadillo  .` can build the package from my branch
