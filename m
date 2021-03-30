From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Tue, 30 Mar 2021 14:15:47 +0000
Message-ID: <117168.c810295666@nixpkgs.nixlore.dev>
In-Reply-To: <117168@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#issuecomment-810295666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really? `sensors` command doesn't read configuration files from /etc unless --config-file is explicitly specified.

/nix/store/vpk48kqrmk3im0nwkab2l4ywvwdv23c3-lm-sensors-3.6.0/bin/sensors uses the config I have locally set up.
