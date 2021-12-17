From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mysql_cant_create_custom_datadir_except_default_value_?= =?utf-8?q?=EF=BC=9F?=
Date: Fri, 17 Dec 2021 20:37:32 +0000
Message-ID: <151093.c997017506@nixpkgs.nixlore.dev>
In-Reply-To: <151093@nixpkgs.nixlore.dev>
References: <151093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151093#issuecomment-997017506
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice you have `services.mysql.dataDir` commented it. If so then the directory won't be created.
