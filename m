From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hack-font: not found by Gnome (or any other app probably)
Date: Sat, 26 Aug 2023 08:03:43 +0000
Message-ID: <234151.c1694220397@nixpkgs.nixlore.dev>
In-Reply-To: <234151@nixpkgs.nixlore.dev>
References: <234151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234151#issuecomment-1694220397
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `fonts.packages` rearranges font files anyway. 
But it seems like a good idea to unify the output directory with other fonts, thanks for catching this!
