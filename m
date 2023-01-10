From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: interpreter package not reproducible
Date: Tue, 10 Jan 2023 07:49:25 +0000
Message-ID: <188978.c1376855248@nixpkgs.nixlore.dev>
In-Reply-To: <188978@nixpkgs.nixlore.dev>
References: <188978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188978#issuecomment-1376855248
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python 3.11 is planned to become the default on unstable after the release of 23.05, following https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#cpython-update-schedule.

There might be other remaining issues in python though, e.g. https://github.com/python/cpython/issues/78274
