From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/tomcat:_configure_default_group_and_fix_b?= =?utf-8?q?roken_default_package_=E2=80=A6?=
Date: Sun, 13 Mar 2022 13:32:25 +0000
Message-ID: <163716.c1066103325@nixpkgs.nixlore.dev>
In-Reply-To: <163716@nixpkgs.nixlore.dev>
References: <163716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163716#issuecomment-1066103325
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that there's no test coverage for tomcat, so I've added a basic test suite that checks if the example app works
