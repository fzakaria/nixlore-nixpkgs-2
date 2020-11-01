From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: 1.4.1 -> 1.5.1
Date: Sun, 01 Nov 2020 18:08:26 +0000
Message-ID: <102263.c720128922@nixpkgs.nixlore.dev>
In-Reply-To: <102263@nixpkgs.nixlore.dev>
References: <102263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102263#issuecomment-720128922
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Looks like sips is still the issue then.

I did find this in another package:
https://github.com/NixOS/nixpkgs/blob/58d1f49993ee726537b18a6b96bfe1bdbae70191/pkgs/misc/emulators/higan/default.nix#L34-L40
