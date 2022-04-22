From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: Could not initialize GLX
Date: Fri, 22 Apr 2022 10:25:13 +0000
Message-ID: <169630.c1106344293@nixpkgs.nixlore.dev>
In-Reply-To: <169630@nixpkgs.nixlore.dev>
References: <169630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169630#issuecomment-1106344293
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> [#66755 (comment)](https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-657305962)

`QT_XCB_GL_INTEGRATION=none` makes it work, but it used to work without it in the past(1-2months ago) using the exact same version of Mathematica.
I am using sway, that might be important.
