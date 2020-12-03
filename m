From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBootstrapTools: set schedulingPriority
Date: Thu, 03 Dec 2020 10:38:47 +0000
Message-ID: <105699.c737857806@nixpkgs.nixlore.dev>
In-Reply-To: <105699@nixpkgs.nixlore.dev>
References: <105699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105699#issuecomment-737857806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems though that the channel did advance 3 days ago.

Deciphering the channel update script https://github.com/NixOS/nixos-channel-scripts/blob/master/mirror-nixos-branch.pl

Called from https://github.com/NixOS/nixos-org-configurations/blob/master/modules/hydra-mirror.nix

Release url is `nixpkgs/trunk/unstable` as defined in `channels.nix`.
