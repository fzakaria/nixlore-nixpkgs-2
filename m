From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microcodeIntel update makes ASUS UX305CA unbootable
Date: Fri, 27 Nov 2020 20:02:10 +0000
Message-ID: <105172.c734969443@nixpkgs.nixlore.dev>
In-Reply-To: <105172@nixpkgs.nixlore.dev>
References: <105172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105172#issuecomment-734969443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a regression, which should be fixed with microcodeIntel 20201118. I forgot to backport them to 20.03 and 20.09, I did that just now. https://github.com/NixOS/nixpkgs/pull/104303#issuecomment-734969279

> Buy ASUS UX305CA laptop

:smile:
