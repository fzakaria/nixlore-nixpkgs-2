From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-*: 1.9.6 -> 1.9.7
Date: Mon, 13 Dec 2021 19:50:09 +0000
Message-ID: <150558.c992822228@nixpkgs.nixlore.dev>
In-Reply-To: <150558@nixpkgs.nixlore.dev>
References: <150558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150558#issuecomment-992822228
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `version` and `sha256` be also bumped in `pkgs/applications/networking/instant-messengers/element/element-{desktop,web}.nix`?

Element (Desktop) version is still reported with `1.9.2`, olm with `3.2.3` (150589).

Was the `update.sh` script used in this update?
