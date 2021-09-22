From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: Fix build for duplicates in locales list
Date: Wed, 22 Sep 2021 19:59:54 +0000
Message-ID: <138955.c925284884@nixpkgs.nixlore.dev>
In-Reply-To: <138955@nixpkgs.nixlore.dev>
References: <138955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138955#issuecomment-925284884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be a better idea to do that in the nix code that validates the option entries?
