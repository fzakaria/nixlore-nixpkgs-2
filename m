From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: 6.4.10 -> 6.4.11 (and higher versions) breaks TPMs on some machines
Date: Mon, 28 Aug 2023 13:19:50 +0000
Message-ID: <251967.c1695688948@nixpkgs.nixlore.dev>
In-Reply-To: <251967@nixpkgs.nixlore.dev>
References: <251967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251967#issuecomment-1695688948
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using 738688f069d3a7add23e2efb5e19a1f279818624 just for the kernel packages and having rest of the system be latest unstable seemed to work, further confirming that this problem is kernel-related.
