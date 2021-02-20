From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove system config kernel parameter
Date: Sat, 20 Feb 2021 00:34:29 +0000
Message-ID: <113570.c782479386@nixpkgs.nixlore.dev>
In-Reply-To: <113570@nixpkgs.nixlore.dev>
References: <113570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113570#issuecomment-782479386
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 what do you think of this? I'd actually prefer a revert.

That said, I'd like to emphasize that I'm not a big fan of - especially that huge - cosmetic changes during regular development since this makes reviews even harder. I mean I'm well-aware of the possibility of per-commit reviews, but why throwing away the "Files changed"-feature? This can be easily done in its own PR.
