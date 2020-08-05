From: "jugmac00" <jugmac00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 1.7.0 -> 2.2.0
Date: Wed, 05 Aug 2020 08:41:05 +0000
Message-ID: <94694.c669064473@nixpkgs.nixlore.dev>
In-Reply-To: <94694@nixpkgs.nixlore.dev>
References: <94694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94694#issuecomment-669064473
X-GitHub-Login: jugmac00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick note on ssh-audit:
- for **reasons** the development happens in the dev branch
- in the dev branch, lots of new features are implemented
- all tests are fixed
- typing is fixed
- code is linted
- ...

The project setup may be tackled after the upcoming 2.3.0 release. As far as I understood the project was created by security specialists, and not by Python developers.

Afaik, Joe said he will release the new version (2.3.0) with all these fixed incorporated theses days (https://github.com/jtesta/ssh-audit/issues/52#issuecomment-666020175).
