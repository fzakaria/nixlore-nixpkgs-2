From: "osama-re" <osama-re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle melpa new fetchers (sourcehut, codeberg)
Date: Sat, 17 Sep 2022 09:55:15 +0000
Message-ID: <190863.c1250040933@nixpkgs.nixlore.dev>
In-Reply-To: <190863@nixpkgs.nixlore.dev>
References: <190863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190863#issuecomment-1250040933
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested them before

emacs-overlay uses nixpkgs melpa script nix-community/emacs-overlay#243, error is here: https://github.com/nix-community/emacs-overlay/actions/runs/3071700783/jobs/4962616731#step:6:45394 

```ERROR: (no-catch unknown-fetcher sourcehut)```

> and after

Yes, i tested it and it updated correctly.
