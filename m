From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use persistent block device names
Date: Sun, 25 Jun 2023 20:09:08 +0000
Message-ID: <236656.c1606248599@nixpkgs.nixlore.dev>
In-Reply-To: <236656@nixpkgs.nixlore.dev>
References: <236656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236656#issuecomment-1606248599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked it down to https://github.com/NixOS/nixpkgs/issues/238791 which will be fixed with the upcoming Darwin stdenv rework; sorry for not linking back.
