From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 26 Nov 2023 16:17:14 +0000
Message-ID: <259629.r1749370898@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#pullrequestreview-1749370898
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested sigrok-cli and pulseview with a LA, tested smuview with a DMM.

Result of `nixpkgs-review pr 259629` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- collectd
- libsigrok
- libsigrokdecode
- pulseview
- python310Packages.sigrok
- python311Packages.sigrok
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
