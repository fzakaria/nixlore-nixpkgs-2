From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Wed, 02 Jun 2021 16:22:28 +0000
Message-ID: <125365.c853167824@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-853167824
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what my intuition would tell me is that either I'm not understanding and using nix-shell wrong somehow or the flutter attribute of nixpkgs is a distinct derivation that takes the already built flutter as an input. Might that be  because of the FHSEnv stuff?
