From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 9.1 -> 9.2
Date: Mon, 17 May 2021 15:41:31 +0000
Message-ID: <123082.c842428771@nixpkgs.nixlore.dev>
In-Reply-To: <123082@nixpkgs.nixlore.dev>
References: <123082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123082#issuecomment-842428771
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should just let-bind the version to inherit everywhere.

I've been thinking about switching us over to building from the release tarballs rather than CVS, which would take care of that issue.  (Not in this PR, though.)
