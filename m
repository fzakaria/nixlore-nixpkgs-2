From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg module: build custom pinentry for specified flavor only
Date: Sun, 08 Aug 2021 16:05:31 +0000
Message-ID: <125112.c894818795@nixpkgs.nixlore.dev>
In-Reply-To: <125112@nixpkgs.nixlore.dev>
References: <125112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125112#issuecomment-894818795
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not specific to this use of pinentry. All pinentry variants suffer from this kind of fragility. https://github.com/NixOS/nixpkgs/issues/133156
