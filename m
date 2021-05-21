From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znc: fixed chown not working after hardening
Date: Fri, 21 May 2021 10:50:07 +0000
Message-ID: <123883.r665335449@nixpkgs.nixlore.dev>
In-Reply-To: <123883@nixpkgs.nixlore.dev>
References: <123883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123883#pullrequestreview-665335449
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather use `cp --no-preserve=ownership`.
