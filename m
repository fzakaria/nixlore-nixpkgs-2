From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono fails to build on aarch64-darwin
Date: Wed, 22 Dec 2021 16:26:33 +0000
Message-ID: <151720.c999705730@nixpkgs.nixlore.dev>
In-Reply-To: <151720@nixpkgs.nixlore.dev>
References: <151720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151720#issuecomment-999705730
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at this a few weeks ago actually and it left me scratching my head because the log looks pretty much identical to the x86_64-darwin one except that some executables are missing. I'll have to add some debug logging to figure out what's going on.
