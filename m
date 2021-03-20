From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.graphite-web: update dependencies
Date: Sat, 20 Mar 2021 20:13:33 +0000
Message-ID: <117056.c803457016@nixpkgs.nixlore.dev>
In-Reply-To: <117056@nixpkgs.nixlore.dev>
References: <117056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117056#issuecomment-803457016
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

I have no clue how https://github.com/graphite-project/graphite-web/blob/1.1.7/tox.ini#L20 works and I also don't which module I would try importing for `pythonImportsCheck`.
