From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Wed, 31 Mar 2021 08:04:56 +0000
Message-ID: <116292.c810865787@nixpkgs.nixlore.dev>
In-Reply-To: <116292@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#issuecomment-810865787
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke NixOS (probably ISO) eval: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/all-firmware.nix#L52
