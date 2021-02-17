From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Wed, 17 Feb 2021 00:57:02 +0000
Message-ID: <113314.c780217995@nixpkgs.nixlore.dev>
In-Reply-To: <113314@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#issuecomment-780217995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am however unsure about enabling the shiboken build for Python 2. It works for me, but I don't know whether I am supposed to do it this way.

We are not building python 2 by default anyway so if it works it works and if not you would need to supply a patch.
