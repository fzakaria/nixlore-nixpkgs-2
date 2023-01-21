From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd-boot: fix tests and upgrade issues
Date: Sat, 21 Jan 2023 00:57:09 +0000
Message-ID: <211723.c1399108645@nixpkgs.nixlore.dev>
In-Reply-To: <211723@nixpkgs.nixlore.dev>
References: <211723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211723#issuecomment-1399108645
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange that the aarch64-linux tests timed out. Is it being double-emulated by qemu? They work on my local machine.
