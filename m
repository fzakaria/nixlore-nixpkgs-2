From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.cupy` build failure on x86_64-linux as of `f0c82885`
Date: Mon, 28 Aug 2023 09:13:06 +0000
Message-ID: <251873.c1695331086@nixpkgs.nixlore.dev>
In-Reply-To: <251873@nixpkgs.nixlore.dev>
References: <251873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251873#issuecomment-1695331086
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela Seems like your action runner (ironically:) run out of space. However, I can't check the issue properly as I don't have access to an Nvidia GPU ATM.
