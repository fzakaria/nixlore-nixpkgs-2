From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: 1.1.3 -> 1.2.1
Date: Sat, 29 May 2021 23:09:44 +0000
Message-ID: <124222.c850911866@nixpkgs.nixlore.dev>
In-Reply-To: <124222@nixpkgs.nixlore.dev>
References: <124222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124222#issuecomment-850911866
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation seems broken layers deep (or I'm just doing it wrong), so I tried instead going the [QEMU route in the wiki](https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_QEMU), and that seems to have worked, although I don't know how to test the output.
