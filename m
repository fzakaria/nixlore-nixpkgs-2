From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_zabbix_6.0.14_=E2=86=92_6.4.6?=
Date: Thu, 12 Oct 2023 19:31:58 +0000
Message-ID: <256991.c1760250516@nixpkgs.nixlore.dev>
In-Reply-To: <256991@nixpkgs.nixlore.dev>
References: <256991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256991#issuecomment-1760250516
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately we cannot support `zabbix` releases which are not LTS because they have such a [short lifespan](https://www.zabbix.com/life_cycle_and_release_policy) - `zabbix` version `6.4` will be EOL before the next version of NixOS is released!
