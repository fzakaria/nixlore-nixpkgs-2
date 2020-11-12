From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.mautrix: 0.5.8 -> 0.8.1
Date: Thu, 12 Nov 2020 15:03:19 +0000
Message-ID: <103319.c726133091@nixpkgs.nixlore.dev>
In-Reply-To: <103319@nixpkgs.nixlore.dev>
References: <103319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103319#issuecomment-726133091
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I figured we should keep packages up to date

That's understandable, but IMHO it's even more important to keep our package-*set* stable than having every single package up-to-date. And in this case, the change would break *existing* stuff.
