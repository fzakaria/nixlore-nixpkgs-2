From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Sun, 16 Jul 2023 10:25:09 +0000
Message-ID: <241356.c1637046424@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1637046424
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First I'd like to apologize for my late response.

I remember trying to track the error and found that install-grub.pl is the only place where it happens.

I will look again when I come back to my deployment script. 
Back then I worked around the error by using systemd-boot. 

When I come back to this error I am not sure if I will be able to reproduce this error because my fedora installation does not exist anymore.
