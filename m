From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gmic:_3.1.6_=E2=86=92_3.2.0?=
Date: Tue, 24 Jan 2023 18:54:13 +0000
Message-ID: <211600.c1402435684@nixpkgs.nixlore.dev>
In-Reply-To: <211600@nixpkgs.nixlore.dev>
References: <211600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211600#issuecomment-1402435684
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream rebased the whole master branch last week and removed the commit messages: https://github.com/GreycLab/gmic/commits/master

This is weird. Provided gmic is a dependency of krita, gimp, darktable & other popular packages, we should probably warn the security team before merging that.
