From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Fri, 16 Feb 2024 07:07:12 +0000
Message-ID: <243671.c1947860682@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1947860682
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently rewriting the guest addition package description. Current state: resizing and clipboard are working on gnome with wayland as well as X11.

If someone wants to give it a try. My changes can be found here: https://github.com/FriedrichAltheide/nixpkgs/tree/release-23.11-virtualboxGuestAdditionsFixes
