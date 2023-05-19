From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix-darwin/home-manager] manual-combined.xml fails to validate
Date: Fri, 19 May 2023 06:02:34 +0000
Message-ID: <196651.c1554053141@nixpkgs.nixlore.dev>
In-Reply-To: <196651@nixpkgs.nixlore.dev>
References: <196651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196651#issuecomment-1554053141
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just downgraded from unstable to `22.11` and I have this issue when moving over the home-manager stuff. My system flake `switch`'d fine, and `nix profile upgrade` also worked fine.

I guess the fix is only for unstable?
