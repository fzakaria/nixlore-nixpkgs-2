From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smokeping: service can't find `fping6`, fails to build system
Date: Tue, 21 Sep 2021 11:57:01 +0000
Message-ID: <138581.c923910741@nixpkgs.nixlore.dev>
In-Reply-To: <138581@nixpkgs.nixlore.dev>
References: <138581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138581#issuecomment-923910741
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix. This probably only popped up recently when the check was introduced: 7d8b303e3fd76ccf58cfe26348e889def3663546
