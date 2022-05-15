From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: Put autoloads behind optional flag
Date: Sun, 15 May 2022 07:33:42 +0000
Message-ID: <171393.c1126878252@nixpkgs.nixlore.dev>
In-Reply-To: <171393@nixpkgs.nixlore.dev>
References: <171393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171393#issuecomment-1126878252
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say I like the idea of having flags to work around bugs in our wrapper code.. I think we should either disable the functionality outright or fix it.
Not add more flags.
