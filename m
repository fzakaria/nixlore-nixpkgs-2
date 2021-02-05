From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: win-spice broken on unstable
Date: Fri, 05 Feb 2021 14:54:23 +0000
Message-ID: <112015.c774081670@nixpkgs.nixlore.dev>
In-Reply-To: <112015@nixpkgs.nixlore.dev>
References: <112015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112015#issuecomment-774081670
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that adding the `-aoa` flag to the relevant p7zip commands fixes the problem locally.
