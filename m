From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity-gtk3: re-introduce at 3.0.2
Date: Wed, 05 May 2021 14:23:05 +0000
Message-ID: <121788.c832729598@nixpkgs.nixlore.dev>
In-Reply-To: <121788@nixpkgs.nixlore.dev>
References: <121788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121788#issuecomment-832729598
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> If I may add to that, could we please make it more explicit that the patch is coming from a PR?

Absolutely, good point.

> url = "https://github.com/audacity/audacity/pull/831.patch";
> would be alot nicer.

The problem with this is that the contents can change when the PR is updated - a specific commit is nice and explicit.
