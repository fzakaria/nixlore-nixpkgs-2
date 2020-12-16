From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: fix IPv6 privacy extensions
Date: Wed, 16 Dec 2020 21:44:18 +0000
Message-ID: <107061.c747059468@nixpkgs.nixlore.dev>
In-Reply-To: <107061@nixpkgs.nixlore.dev>
References: <107061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107061#issuecomment-747059468
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please make sure that systemd 247.1 is in master before the channels are unblocked? I would rather not get hundreds of users experiencing https://github.com/NixOS/nixpkgs/issues/106791 / https://github.com/systemd/systemd/issues/17768.
