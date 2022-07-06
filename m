From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge-3.8.1 fails to build
Date: Wed, 06 Jul 2022 13:17:50 +0000
Message-ID: <179724.c1176211675@nixpkgs.nixlore.dev>
In-Reply-To: <179724@nixpkgs.nixlore.dev>
References: <179724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179724#issuecomment-1176211675
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably worth bumping the package to version 4.x? The changelog mentions dropping boost entirely.

Oh yep! I'll take a look at bumping this to 4.0.2. It doesn't look trivial though based on the 4.x release notes. I'll see how far I get, and if takes too long, I think we should just pin the boost version.
