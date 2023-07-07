From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Fri, 07 Jul 2023 10:15:33 +0000
Message-ID: <240444.c1625188508@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-1625188508
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what happened, but after recent system update and `rm -rf ~/.cache/JetBrains/Fleet` it is launching for me, but only through Jetbrains Toolbox - the script doesn't work.

It seems to start in it's own `bwrap` environment
