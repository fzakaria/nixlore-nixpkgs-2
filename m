From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.server-mysql and zabbix.server-pgsql broken on master
Date: Sat, 15 Aug 2020 21:08:53 +0000
Message-ID: <95532.c674447436@nixpkgs.nixlore.dev>
In-Reply-To: <95532@nixpkgs.nixlore.dev>
References: <95532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95532#issuecomment-674447436
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I'm under the impression this breakage wasn't introduced with a change in the `zabbix.server-mysql` package, so I'm left to believe something changed in `nixpkgs` which caused this. From your quick look is that not the case? :confused:
