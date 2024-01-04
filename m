From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Thu, 04 Jan 2024 21:17:51 +0000
Message-ID: <259629.c1877772630@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#issuecomment-1877772630
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything still builds fine. I use the changes in this PR for months now on 23.11 and had no issues so far.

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
