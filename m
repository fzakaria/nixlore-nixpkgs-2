From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Wed, 17 May 2023 20:47:27 +0000
Message-ID: <229470.c1552064516@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1552064516
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I filed https://gcc.gnu.org/PR109898 upstream to track proper resolution.

Thanks! I hadn't found the time to figure out whether the problem was in gcc or further upstream in the autoconf/automake/etc templates (and wasn't sure gcc would welcome reports for such possibly-upstream problems). Great to track a proper solution :+1:
