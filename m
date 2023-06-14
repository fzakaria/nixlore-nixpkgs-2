From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: make overriding boot.initrd.systemd.package a little easier by using mkDefault
Date: Wed, 14 Jun 2023 20:49:46 +0000
Message-ID: <237820.r1480282279@nixpkgs.nixlore.dev>
In-Reply-To: <237820@nixpkgs.nixlore.dev>
References: <237820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237820#pullrequestreview-1480282279
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yea this is for the best. We do still need to [seriously reconsider](https://gist.github.com/ElvishJerricco/ca36d26fd30b78b211aea10604b9885e) our avoidance of the full systemd package. But that can be a separate PR.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
