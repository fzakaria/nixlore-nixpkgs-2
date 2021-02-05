From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.hfs: remove from Libsystem and mark broken
Date: Fri, 05 Feb 2021 19:25:22 +0000
Message-ID: <111468.c774239409@nixpkgs.nixlore.dev>
In-Reply-To: <111468@nixpkgs.nixlore.dev>
References: <111468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111468#issuecomment-774239409
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think hfs required at some point for some packages. I would bet Apple is not using them much internally any more. Regardless, it's not too hard to add it as an additional dependency where it is.
