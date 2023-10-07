From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.05] zabbix: 6.0.14 -> 6.0.21, zabbix50: 5.0.33 -> 5.0.37, zabbix40: 4.0.44 -> 4.0.48
Date: Sat, 07 Oct 2023 10:52:37 +0000
Message-ID: <256759.r1663039458@nixpkgs.nixlore.dev>
In-Reply-To: <256759@nixpkgs.nixlore.dev>
References: <256759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256759#pullrequestreview-1663039458
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything builds and the release notes look reasonable.

Result of `nixpkgs-review pr 256759` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- zabbix.agent (zabbix60.agent)
- zabbix.agent2 (zabbix60.agent2)
- zabbix.proxy-mysql (zabbix60.proxy-mysql)
- zabbix.proxy-pgsql (zabbix60.proxy-pgsql)
- zabbix.proxy-sqlite (zabbix60.proxy-sqlite)
- zabbix.server (zabbix.server-pgsql ,zabbix60.server ,zabbix60.server-pgsql)
- zabbix.server-mysql (zabbix60.server-mysql)
- zabbix.web (zabbix60.web)
- zabbix50.agent
- zabbix50.agent2
- zabbix50.proxy-mysql
- zabbix50.proxy-pgsql
- zabbix50.proxy-sqlite
- zabbix50.server (zabbix50.server-pgsql)
- zabbix50.server-mysql
- zabbix50.web

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
