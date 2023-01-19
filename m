From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.2.0 -> 1.8.0
Date: Thu, 19 Jan 2023 10:28:52 +0000
Message-ID: <210287.c1396751792@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287#issuecomment-1396751792
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for bothering you so much. Still, why can't we do something like `find -type d -name '.git' -exec rm 
{} \;`? We don't need the git log of deps anyway.
