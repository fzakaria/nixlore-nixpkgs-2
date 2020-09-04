From: "falkTX" <falkTX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Fri, 04 Sep 2020 16:14:29 +0000
Message-ID: <96548.c687246067@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-687246067
X-GitHub-Login: falkTX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You dont need those.

Just set the usual CC, CXX, CFLAGS, CXXFLAGS and LDFLAGS.
