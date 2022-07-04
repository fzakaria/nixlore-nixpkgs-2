From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.typogrify: reduce dependencies
Date: Mon, 04 Jul 2022 22:33:26 +0000
Message-ID: <180120.r1027919453@nixpkgs.nixlore.dev>
In-Reply-To: <180120@nixpkgs.nixlore.dev>
References: <180120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180120#pullrequestreview-1027919453
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The django/jinja-related functionality should still work fine since envs where a web app uses them would have these available anyway, right? At least that's my understanding. If so, LGTM :)

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
