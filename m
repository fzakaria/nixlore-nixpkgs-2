From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: timeshift (System restore tool for Linux)
Date: Thu, 04 Jun 2020 17:35:55 +0000
Message-ID: <89348.c639000524@nixpkgs.nixlore.dev>
In-Reply-To: <89348@nixpkgs.nixlore.dev>
References: <89348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89348#issuecomment-639000524
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Being able to offline timeshift non-NixOS distros from your NixOS installation seems like the most sensible use-case.

Actually, my original motivation is to rescue my Debian Testing in the laptop.

It crashed after the system partition was filled up suddenly (probably by the inflating system logs). 

I have a working NixOS installation in a USB stick (it  is one of the very distros that can be installed onto a removable storage device, making it boot able elsewhere and not affecting the local boot loader at the same time.), and it seems to be a good idea to rescue it from the USB stick.

It's probably a bit user-specific. :sweat_smile:

BTW, what is the Nixy way to deal with the trouble if something similar (something fills up the disk space suddenly) happen to a NixOS installation?

Thanks you very much for answering, and for this wonderful distro!
