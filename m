From: "dlouwers" <dlouwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Mon, 27 Nov 2023 20:12:35 +0000
Message-ID: <243671.c1828513393@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1828513393
X-GitHub-Login: dlouwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have downloaded the standard ISO from https://nixos.org/download.html#nixos-iso
Looking at the last line of my config this seems to indeed be 23.05.
Your alternative line seems to have worked. It produced a valid rebuild after which I did a reboot. However I still don't seems to have things like automatic resizing and clipboard support working. Do they need to be enabled separately somehow?
