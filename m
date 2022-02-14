From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.treeo: 0.4.0 -> 0.0.9
Date: Mon, 14 Feb 2022 07:14:01 +0000
Message-ID: <159933.c1038732382@nixpkgs.nixlore.dev>
In-Reply-To: <159933@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933#issuecomment-1038732382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just confused re the version downgrade. o/w LGTM. if the 0.0.9 version is actually newer than 0.4.0, I think it my actually be preferable to just move to an `unstable-yyyy-mm-dd` version.

The previous version was accidentally called 0.4.0 instead of 0.0.4. See https://github.com/cgarciae/treeo/releases and https://pypi.org/project/treeo/#history.
So 0.0.9 is the most recent version.
I don't see why we should deviate from upstream versioning.
