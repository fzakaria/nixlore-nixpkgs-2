From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 19:16:37 +0000
Message-ID: <243459.c1636304062@nixpkgs.nixlore.dev>
In-Reply-To: <243459@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#issuecomment-1636304062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Coredis is missing checkInputs.
> 
> The coredis wheel does not contain any tests

Use `fetchFromGitHub`.
