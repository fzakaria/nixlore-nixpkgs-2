From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.python-lzo: 1.12 -> 1.14
Date: Thu, 30 Dec 2021 22:27:15 +0000
Message-ID: <152654.c1003200340@nixpkgs.nixlore.dev>
In-Reply-To: <152654@nixpkgs.nixlore.dev>
References: <152654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152654#issuecomment-1003200340
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah tebreak is broken becaus pysam was bumped in e21c4b303660322f0fc240f13d800b9b77e39c01 and has a build failure. This LGTM.
