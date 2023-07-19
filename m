From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Wed, 19 Jul 2023 02:54:21 +0000
Message-ID: <244135.c1641307658@nixpkgs.nixlore.dev>
In-Reply-To: <244135@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#issuecomment-1641307658
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In
```
python310Packages.jsonschema: 4.17.3 -> 4.18.4, add SuperSandro2000 as maintainer

https://github.com/python-jsonschema/jsonschema/blob/main/CHANGELOG.rst

Not updating to 4.18.4 as it adds a new test which fails and one
attribute
https://github.com/python-jsonschema/jsonschema/compare/v4.18.3...v4.18.4
```
the new version should be 4.18.3.
Also, what does "and one attribute" mean?
