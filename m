From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.36 -> 0.36.1
Date: Thu, 18 Feb 2021 09:11:05 +0000
Message-ID: <112710.c781198171@nixpkgs.nixlore.dev>
In-Reply-To: <112710@nixpkgs.nixlore.dev>
References: <112710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112710#issuecomment-781198171
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Crystal has a dependency on previous versions so crystal on darwin would be broken.

Sure, but it's already broken. There is no change to any of the dependencies in this, so bumping 0.36 to 0.36.1 cannot be the cause of breakage.
