From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Sun, 16 Apr 2023 20:59:00 +0000
Message-ID: <199379.c1510486504@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#issuecomment-1510486504
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, perhaps I'm using it wrong, but I've added `pipewire.pulse` to `buildInputs` on my [personal derivation](https://github.com/huantianad/nixos-config/blob/c7d4505a57534d9e7c62b059f361e922e1a992ad/packages/discord-screenaudio/default.nix), and it still doesn't seem to work.
