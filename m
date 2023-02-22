From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.paste: disable failing test on Python 3.11
Date: Wed, 22 Feb 2023 03:34:47 +0000
Message-ID: <217499.c1439392337@nixpkgs.nixlore.dev>
In-Reply-To: <217499@nixpkgs.nixlore.dev>
References: <217499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217499#issuecomment-1439392337
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My feelings these days is that anybody still using Paste should stop.

Can we remove it?
It seems to be an optional dependency of sqlobject.
Though gnomecast and pastedeploy look like tougher cases.
cc @SuperSandro2000 @emilytrau
