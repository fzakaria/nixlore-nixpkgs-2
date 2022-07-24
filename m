From: "LinusDierheimer" <LinusDierheimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 24 Jul 2022 10:05:34 +0000
Message-ID: <176819.c1193285908@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1193285908
X-GitHub-Login: LinusDierheimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the presets aren't required, they _can_ be loaded by `--load-config` if they exist. They are mainly there for convenience. I don't think it is too big of a deal, if they are missing from the initial package.
