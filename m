From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: make version widening more robust
Date: Sat, 24 Dec 2022 06:23:56 +0000
Message-ID: <206460.c1364471261@nixpkgs.nixlore.dev>
In-Reply-To: <206460@nixpkgs.nixlore.dev>
References: <206460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206460#issuecomment-1364471261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why not use `pythonRelaxDepsHook`?
> 
> that only works with requirements.txt

No, also with `pyproject.toml` and some others.
