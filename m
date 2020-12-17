From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Thu, 17 Dec 2020 19:58:09 +0000
Message-ID: <104010.c747667303@nixpkgs.nixlore.dev>
In-Reply-To: <104010@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#issuecomment-747667303
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv home-manager doesn't have emacs packaging infrastructure. `emacsWithPackages` from nixpkgs is what actually builds the wrapped Emacs with dependencies.
