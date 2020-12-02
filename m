From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: timeshift (System restore tool for Linux)
Date: Wed, 02 Dec 2020 22:21:33 +0000
Message-ID: <89348.c737531168@nixpkgs.nixlore.dev>
In-Reply-To: <89348@nixpkgs.nixlore.dev>
References: <89348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89348#issuecomment-737531168
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be needed by most of the NixOS users. But the project itself seems to be easy to build (with well-written make files and simple dependencies), and there ale situations that for it to save the day. (NixOS is the only Linux distro that can be successfully installed into a usb stick wihout messing up the /boot partition on the machine or special tweaks for the persistance like persist file/aufs).
I can write one when I have time.
