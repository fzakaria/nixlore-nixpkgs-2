From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: add option for user-specified container dependencies
Date: Sat, 19 Feb 2022 18:34:27 +0000
Message-ID: <156509.c1046079250@nixpkgs.nixlore.dev>
In-Reply-To: <156509@nixpkgs.nixlore.dev>
References: <156509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156509#issuecomment-1046079250
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, skipped the option. Should I close the PR or turn it into an alias? (ex. `containers."A".unit` → `systemd.targets."container@A.service"`)
