From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedparser: keep 5.2.1 available for python-2.7
Date: Wed, 09 Dec 2020 20:20:25 +0000
Message-ID: <106457.c742024769@nixpkgs.nixlore.dev>
In-Reply-To: <106457@nixpkgs.nixlore.dev>
References: <106457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106457#issuecomment-742024769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106457` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rawdog

Please disable tests for rawdog and add an pythonImportsCheck.
```
rawdog.log
136:Ran 0 tests in 0.000s
```
