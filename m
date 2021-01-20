From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-appbuilder: 2.3.0 -> 3.1.1
Date: Wed, 20 Jan 2021 13:34:58 +0000
Message-ID: <109986.c763609156@nixpkgs.nixlore.dev>
In-Reply-To: <109986@nixpkgs.nixlore.dev>
References: <109986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109986#issuecomment-763609156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, this is not enough for a good review. If it instantly breaks on master we did not test it properly.

That's not what I'm saying. You can check whether the package works after upgrading, but then you also have to check whether everything still builds after merging.
