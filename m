From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 22:04:57 +0000
Message-ID: <156808.c1040842503@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040842503
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a debate between purity and convenience and I'd go with purity because I don't wanna be hit by bad decisions later on.
