From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.locust: init at 2.14.1
Date: Sat, 12 Aug 2023 13:19:33 +0000
Message-ID: <199746.c1675911762@nixpkgs.nixlore.dev>
In-Reply-To: <199746@nixpkgs.nixlore.dev>
References: <199746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199746#issuecomment-1675911762
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

main folder contains a pryproject.toml https://github.com/locustio/locust/blob/master/pyproject.toml have you tried packaging it with poetry2nix ? it should make the package easier to maintain.
