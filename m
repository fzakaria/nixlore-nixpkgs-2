From: "almereyda" <almereyda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.wireguard options
Date: Thu, 18 Sep 2025 21:01:40 +0000
Message-ID: <141632.c3309715209@nixpkgs.nixlore.dev>
In-Reply-To: <141632@nixpkgs.nixlore.dev>
References: <141632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141632#issuecomment-3309715209
X-GitHub-Login: almereyda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that, in some cases it might still be desireable to drop an initrd WireGuard interface, such as with trusted networks that contain a Tang server which is only needed in initrd by Clevis.
