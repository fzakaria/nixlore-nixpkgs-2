From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma on wayland apps doesn't work properly
Date: Wed, 02 Jun 2021 17:52:53 +0000
Message-ID: <107595.c853259178@nixpkgs.nixlore.dev>
In-Reply-To: <107595@nixpkgs.nixlore.dev>
References: <107595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107595#issuecomment-853259178
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this should have been solved with [this patch](https://github.com/NixOS/nixpkgs/blob/7db379d016a9bad7b7da9b81103ab7454faa3344/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch).
