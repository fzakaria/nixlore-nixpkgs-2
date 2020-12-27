From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 27 Dec 2020 16:57:16 +0000
Message-ID: <102547.c751491053@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-751491053
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current nixos-unstable works fine for me, but I don't really use alsa nor am I familiar with how it is supposed to work (didn't have much success when I gave it a quick try in the previous version though). @ilya-fedin can you edit the alsa bits in the OP since you seem to be familiar with it? If not, please update me on fixed/new known issues you encounter.

@bbigras plasma/gnome volume widgets aren't working at all here it seems, I think the keyboard volume buttons go through those... IIRC they are supposed to work with the fake pulse server though, not sure what the problem there is
