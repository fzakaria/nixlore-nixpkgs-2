From: "lattwood" <lattwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Wed, 09 Aug 2023 15:18:09 +0000
Message-ID: <223579.c1671610399@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1671610399
X-GitHub-Login: lattwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this has been patched in systemd upstream, and was released in 254!

https://github.com/systemd/systemd/commit/f26c794308975a875a98faf22a6650d7134f17c1

I wouldn't know where to begin with bumping this version, could someone give some pointers? heh
