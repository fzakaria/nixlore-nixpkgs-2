From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Mon, 16 Jan 2023 23:43:09 +0000
Message-ID: <211151.c1384675391@nixpkgs.nixlore.dev>
In-Reply-To: <211151@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#issuecomment-1384675391
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be possible to test if qemu can simulate a read only variable store.

I don't see how the test failure could be related to my change? How does one even view ofborg's output anyway?
