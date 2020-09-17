From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improved module errors
Date: Thu, 17 Sep 2020 15:11:59 +0000
Message-ID: <98155.c694302925@nixpkgs.nixlore.dev>
In-Reply-To: <98155@nixpkgs.nixlore.dev>
References: <98155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98155#issuecomment-694302925
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that it needs to be of scope in this PR (as it already improves the status quo),
but suggesting what users can do would really make it easier for beginners.

For example when there's a conflict the user can either remove one value or use `mkForce`.
