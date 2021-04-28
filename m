From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.virtualenv: can't be built because importlib-resources dropped support for python2
Date: Wed, 28 Apr 2021 14:46:03 +0000
Message-ID: <121011.c828515704@nixpkgs.nixlore.dev>
In-Reply-To: <121011@nixpkgs.nixlore.dev>
References: <121011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121011#issuecomment-828515704
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the standard answer here is that we can add an older version of the package to enable the python2 support. Patches are welcome.
