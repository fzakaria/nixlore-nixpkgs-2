From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 13:16:07 +0000
Message-ID: <189717.c1236339540@nixpkgs.nixlore.dev>
In-Reply-To: <189717@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#issuecomment-1236339540
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation suggests that it is by default set to `/usr/bin/convert` and `/usr/bin/gs` respectively and thereby non-empty, so I guess it should be clarified if that is the case.

https://paperless-ngx.readthedocs.io/en/latest/configuration.html#binaries
