From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: init at 1.10.2
Date: Thu, 03 Jun 2021 06:08:40 +0000
Message-ID: <125466.c853594134@nixpkgs.nixlore.dev>
In-Reply-To: <125466@nixpkgs.nixlore.dev>
References: <125466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125466#issuecomment-853594134
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ory hydra is called "hydra". I know that there's a Nix hydra system as well, but nothing is occupying `pkgs.hydra` as a name. Perhaps this should all be part of something like `pkgs.ory-hydra` and `pkgs.ory-kratos`?
