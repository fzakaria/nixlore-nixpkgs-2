From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 19 Oct 2021 22:52:13 +0000
Message-ID: <102547.c947163805@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-947163805
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got something that used to build, now it gets part way there and fails because it wants a python with more python libs available and I'm losing interest fast. https://github.com/cole-mickens/nixcfg/blob/c5b218446a57a3b9d0e74d53674e1ef63318dd49/pkgs/wireplumber/default.nix

Plus, it includes `cpptoml` and a patch one would need for it, so it's not for nothing.
