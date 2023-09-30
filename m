From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 1.5.0 -> 1.6.0
Date: Sat, 30 Sep 2023 07:33:09 +0000
Message-ID: <137296.c1741704762@nixpkgs.nixlore.dev>
In-Reply-To: <137296@nixpkgs.nixlore.dev>
References: <137296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137296#issuecomment-1741704762
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could move numpy to an optiona-dependency though [maxbachmann/RapidFuzz@`a43deeb`/setup.py#L19](https://github.com/maxbachmann/RapidFuzz/blob/a43deeb823e0575eda22a1d7641e62c41170b016/setup.py#L19)

> Please take a look at our docs for the standard way to do this in python [`fa3efb7`/doc/languages-frameworks/python.section.md#optional-extra-dependencies-python-optional-dependencies](https://github.com/NixOS/nixpkgs/blob/fa3efb7a1c26fe679c38b75a2f42b3b289448b50/doc/languages-frameworks/python.section.md#optional-extra-dependencies-python-optional-dependencies)

I've finally got around to implement this in https://github.com/NixOS/nixpkgs/pull/258152. This is my first attempt in contribution to nixpkgs so do expect issues! Apologies in advance.
