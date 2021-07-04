From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.14.1 -> 0.15.0
Date: Sun, 04 Jul 2021 01:01:00 +0000
Message-ID: <129191.c873493859@nixpkgs.nixlore.dev>
In-Reply-To: <129191@nixpkgs.nixlore.dev>
References: <129191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129191#issuecomment-873493859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't reformat packages you don't maintain while bumping.

> and it inflates diffs unnecessarily.

I don't have a problem with that.

> The listed maintainer has the say when it comes to styling

Maintainer does not really grant you any special role, duties or responsibilities. Some people have strong feelings about this but usually I would just merge this as is without any intervention.

> Also, what happened to the rev line?

The repo structure changed and the tag contains a ``/`` which is URL encoded.
