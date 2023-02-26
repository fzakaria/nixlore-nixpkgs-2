From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to create an output "var"
Date: Sun, 26 Feb 2023 09:24:02 +0000
Message-ID: <218011.c1445307339@nixpkgs.nixlore.dev>
In-Reply-To: <218011@nixpkgs.nixlore.dev>
References: <218011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218011#issuecomment-1445307339
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you'd also have to set `$var` somewhere; perhaps in `preConfigure`.
EDIT: and `outputs`? idk
