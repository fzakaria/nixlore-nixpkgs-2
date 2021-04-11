From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sun, 11 Apr 2021 17:13:28 +0000
Message-ID: <118921.c817340501@nixpkgs.nixlore.dev>
In-Reply-To: <118921@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#issuecomment-817340501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build with `nixpkgs-review pr 118921` does not work for some reason, but when i'm in the shell, i can build it with `nix-build . -A unvanquished`. This way the build works, i can start the game and join a server. The game works stable, i played for half an hour.
> 
> I will test again when the desktop file is ready.

The problem is that ofborg-eval is red.
