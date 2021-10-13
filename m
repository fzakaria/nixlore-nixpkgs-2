From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tornado_5: 5.1.1 -> 6.1
Date: Wed, 13 Oct 2021 02:08:15 +0000
Message-ID: <141272.c941845263@nixpkgs.nixlore.dev>
In-Reply-To: <141272@nixpkgs.nixlore.dev>
References: <141272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141272#issuecomment-941845263
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. Is it possible to prevent auto-updates for packages like this so we don't have to keep these dummy PRs open? E.g. setting updateScript to just call "exit 1" or something?
