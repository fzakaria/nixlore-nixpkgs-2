From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk.frameworks.CoreSymbolication: expose under SDK 11.0
Date: Mon, 05 Jul 2021 02:34:02 +0000
Message-ID: <129292.c873738768@nixpkgs.nixlore.dev>
In-Reply-To: <129292@nixpkgs.nixlore.dev>
References: <129292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129292#issuecomment-873738768
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also a `darwin.CoreSymbolication` that might fit the mold here too, but I figured it was safer to use the version from the SDK, even if it is a private framework...
