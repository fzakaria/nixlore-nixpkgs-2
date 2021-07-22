From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: Add nix-update-script support
Date: Thu, 22 Jul 2021 08:55:45 +0000
Message-ID: <131006.c884755443@nixpkgs.nixlore.dev>
In-Reply-To: <131006@nixpkgs.nixlore.dev>
References: <131006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131006#issuecomment-884755443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update does not need this entry in each package and also works flawlessly on staging. IMO we should remove all occurrences of this.
