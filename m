From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.jax` build failure on x86_64-linux as of `7554374d`
Date: Wed, 03 Aug 2022 23:40:15 +0000
Message-ID: <183173.c1204585967@nixpkgs.nixlore.dev>
In-Reply-To: <183173@nixpkgs.nixlore.dev>
References: <183173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183173#issuecomment-1204585967
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcwitt for the darwin builds take a look at https://github.com/NixOS/nixpkgs/pull/184395, if you have enough context you can review it, if not you can pick out some of the changes and add them to your own PR and see if they help.
