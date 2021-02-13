From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.transitions: 0.8.6 -> 0.8.7
Date: Sat, 13 Feb 2021 20:54:32 +0000
Message-ID: <113037.c778677097@nixpkgs.nixlore.dev>
In-Reply-To: <113037@nixpkgs.nixlore.dev>
References: <113037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113037#issuecomment-778677097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Support for Python 2 is dropped.

If it is a widely used library we may need to add a disabled for python 2.

> We could add pygraphviz to checkInputs only on Python 3.

We usually don't do this.
