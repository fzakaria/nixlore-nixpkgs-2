From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack creates executables with (potentially invalid) nix store paths
Date: Mon, 01 Jun 2020 10:06:51 +0000
Message-ID: <89280.c636757197@nixpkgs.nixlore.dev>
In-Reply-To: <89280@nixpkgs.nixlore.dev>
References: <89280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89280#issuecomment-636757197
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt Unfortunately this is a `stack` problem, and it not directly related to nixpkgs.

Please file a bug report about this on the stack repo.  (This is a pet-peeve of mine as well, and I appreciate if you could link the upstream issue in this thread.)

I'm going to go ahead and close this, but if you think this is actually a nixpkgs problem, and there is something we could do in nixpkgs to fix this, please feel free to reopen.
