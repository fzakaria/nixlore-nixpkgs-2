From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diskcache: 4.1.0 -> 5.1.0
Date: Fri, 15 Jan 2021 00:01:43 +0000
Message-ID: <109362.c760553957@nixpkgs.nixlore.dev>
In-Reply-To: <109362@nixpkgs.nixlore.dev>
References: <109362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109362#issuecomment-760553957
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have darwin to test but `[1m[31mE   PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'[0m` looks system specific.

I can disable tests on darwin maybe?
