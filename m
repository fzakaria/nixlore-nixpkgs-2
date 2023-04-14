From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix cross, drop python2
Date: Fri, 14 Apr 2023 14:57:48 +0000
Message-ID: <226123.c1508710264@nixpkgs.nixlore.dev>
In-Reply-To: <226123@nixpkgs.nixlore.dev>
References: <226123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226123#issuecomment-1508710264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> takes both python(2) and python3

It takes `null` because `python` is an alias or maybe not even that anymore.
