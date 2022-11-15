From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Fix infinite loop in GNOME Keyring
Date: Tue, 15 Nov 2022 00:19:52 +0000
Message-ID: <201229.c1314583553@nixpkgs.nixlore.dev>
In-Reply-To: <201229@nixpkgs.nixlore.dev>
References: <201229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201229#issuecomment-1314583553
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How urgent is this?  From a quick glance on a previous glib-only PR, the total rebuild amount could be like 57k.

Well, my gnome-keyring is on all machines all-time at 100%. I cannot disable it, because I need the VPN which depends on. On laptop battery drain is very high.

I would be very appreciated if someone add the fix soon.
