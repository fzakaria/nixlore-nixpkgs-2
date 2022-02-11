From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.furo: 2021.10.9 -> 2022.1.2
Date: Fri, 11 Feb 2022 11:15:17 +0000
Message-ID: <155717.c1036098429@nixpkgs.nixlore.dev>
In-Reply-To: <155717@nixpkgs.nixlore.dev>
References: <155717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155717#issuecomment-1036098429
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or since kitty is an application, use a packageOverride to pin the desired furo version.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#overriding-python-packages-overriding-python-packages
