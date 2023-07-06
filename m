From: "thanasisn" <thanasisn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc always fail after nixos-rebuild switch
Date: Thu, 06 Jul 2023 15:00:33 +0000
Message-ID: <240727.c1623837634@nixpkgs.nixlore.dev>
In-Reply-To: <240727@nixpkgs.nixlore.dev>
References: <240727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240727#issuecomment-1623837634
X-GitHub-Login: thanasisn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luochen1990  I am using this: https://nixos.wiki/wiki/Tinc.
I have a lot of experience with tinc, on other distros. I use the configuration.nix file and works to a point.
I can connect from nixos to my other hosts on the network, but not the opposite. The other machines can not find nixos IP.
Also, on nixos there is no network interface for the tinc.
I am very new to nixos and trying to setup test host with my usual setup in a VM, I will try it an on hardware later.
Can you point me to the tinc module config in order to try?
For me restarting or rebooting do nothing.
