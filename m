From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.somajo: 2.1.2 -> 2.1.3
Date: Sun, 07 Mar 2021 08:15:49 +0000
Message-ID: <115234.c792236715@nixpkgs.nixlore.dev>
In-Reply-To: <115234@nixpkgs.nixlore.dev>
References: <115234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115234#issuecomment-792236715
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> warning: python-include-tests
> Add a `checkPhase` for tests, or at least `pythonImportsCheck`.
> 
> See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

@rmcgibbo  seems like this lint is misfiring. I created a PR here: https://github.com/jtojnar/nixpkgs-hammering/pull/90 perhaps you could have a look at it?
