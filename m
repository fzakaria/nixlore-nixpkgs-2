From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sun, 05 Nov 2023 12:19:24 +0000
Message-ID: <146636.c1793721201@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793721201
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close this issue them. Probably most people will want to use OpenTabletDriver with osu! anyway since it offers more features (at least myself I prefer to use external otd with osu! because of plugins), so setting `services.opentabletdriver.enable = true` should be an ok workaround for most people.

Everyone else can just setup it manually now as described in this issue.
