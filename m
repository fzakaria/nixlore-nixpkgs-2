From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: enable initrd-udevadm-cleanup-db.service in systemd stage 1
Date: Thu, 18 Aug 2022 04:49:07 +0000
Message-ID: <185116.r1076692914@nixpkgs.nixlore.dev>
In-Reply-To: <185116@nixpkgs.nixlore.dev>
References: <185116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185116#pullrequestreview-1076692914
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So we have to find a way to avoid LUKS devices of that nature being broken before we can enable this.
