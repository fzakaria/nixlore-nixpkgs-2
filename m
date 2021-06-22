From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Tue, 22 Jun 2021 00:36:52 +0000
Message-ID: <94108.c865436511@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-865436511
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wxWidgets/Phoenix/blob/64e5d863f7833f10df6a0fbcf3221a730562224b/requirements/install.txt appears to impose runtime requirements for `numpy` and `pillow`.
What should be done?
