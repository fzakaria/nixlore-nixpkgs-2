From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Sun, 04 Jun 2023 20:05:48 +0000
Message-ID: <235148.c1575694717@nixpkgs.nixlore.dev>
In-Reply-To: <235148@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1575694717
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your report @dschrempf! :)
IMO there are definitely enough reasons to disable the `XOAUTH2` support by default so I've opened https://github.com/NixOS/nixpkgs/pull/235959 for it.
