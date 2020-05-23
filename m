From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Sat, 23 May 2020 23:16:34 +0000
Message-ID: <88610.c633152659@nixpkgs.nixlore.dev>
In-Reply-To: <88610@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#issuecomment-633152659
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, didn't get to this before now, but we should probably add the alias for 20.03 to be extra safe of not breaking someones own script in a stable release ;-)

More realistically, I kind of doubt anybody uses wireguard-go on Nix. The person who added this package originally disappeared immediately after.
