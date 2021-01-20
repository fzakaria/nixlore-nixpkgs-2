From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pytest-order: init at 0.9.4
Date: Wed, 20 Jan 2021 12:15:38 +0000
Message-ID: <110141.c763565128@nixpkgs.nixlore.dev>
In-Reply-To: <110141@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141#issuecomment-763565128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Ran 0 tests in 0.000s"

You need to run the tests. If they are not distributed on PyPI, you can use `fetchFromGitHub`.
