From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diskcache: 4.1.0 -> 5.1.0
Date: Fri, 15 Jan 2021 10:02:23 +0000
Message-ID: <109362.c760796496@nixpkgs.nixlore.dev>
In-Reply-To: <109362@nixpkgs.nixlore.dev>
References: <109362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109362#issuecomment-760796496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have darwin to test but `�[1m�[31mE PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'�[0m` looks system specific.

This is an issue with the darwin sandbox.

> I can disable tests on darwin maybe?

Yeah sure, go ahead.
