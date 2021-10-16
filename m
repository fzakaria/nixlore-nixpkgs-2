From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable EFI initrd loader
Date: Sat, 16 Oct 2021 02:02:53 +0000
Message-ID: <140587.c944838424@nixpkgs.nixlore.dev>
In-Reply-To: <140587@nixpkgs.nixlore.dev>
References: <140587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140587#issuecomment-944838424
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's as simple as no one using `systemd-boot` updated and rebooted to the latest kernel since a 5.10. I assume `grub` is not affected here, but I'm not sure.
