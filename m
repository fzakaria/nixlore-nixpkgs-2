From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8723bs: remove
Date: Mon, 03 Jul 2023 13:16:55 +0000
Message-ID: <237791.c1618244675@nixpkgs.nixlore.dev>
In-Reply-To: <237791@nixpkgs.nixlore.dev>
References: <237791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237791#issuecomment-1618244675
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks unstable small, because it's still part of `nixos/modules/hardware/all-firmware.nix`.
