From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Thu, 29 Apr 2021 23:52:14 +0000
Message-ID: <120912.c829702884@nixpkgs.nixlore.dev>
In-Reply-To: <120912@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#issuecomment-829702884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I also split `name` into `pname` and `version`, because that's a thing we're doing now, right?

Yes.

> And I added myself as maintainer, because my understanding is packages aren't supposed to go maintainerless. I have almost no knowledge of opusfile though.

That is not a per say requirement. It is an advantage but mostly we need people that want the package to work and fix bugs when dependencies change.
