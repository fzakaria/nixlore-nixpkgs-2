From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 23:24:48 +0000
Message-ID: <94610.c674591603@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674591603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While migrating I added the `-v` flag: https://github.com/Mic92/nixpkgs/commit/a082a7df35ad7cb3a029d559a22e4b307807e620
It makes looking for errors so much easier while not being that verbose. I think we should add it as it makes it easier to locate errors.
