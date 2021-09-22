From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Wed, 22 Sep 2021 15:11:51 +0000
Message-ID: <138918.c925025085@nixpkgs.nixlore.dev>
In-Reply-To: <138918@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#issuecomment-925025085
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 4. e.g. on nix unstable `nix --option allow-import-from-derivation false build github:NixOS/nixpkgs#nixosTests.trafficserver` fails.
