From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Tue, 22 Sep 2020 21:09:27 +0000
Message-ID: <96985.c696983119@nixpkgs.nixlore.dev>
In-Reply-To: <96985@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#issuecomment-696983119
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar that makes sense, thanks.  I'll update this PR to just use the right mkDerivation and test that, so we can either choose to merge or wait for a bigger refactoring.
