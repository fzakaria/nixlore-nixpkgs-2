From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: properly configure mariadb for galera recovery
Date: Wed, 17 Feb 2021 19:25:43 +0000
Message-ID: <113487.c780794334@nixpkgs.nixlore.dev>
In-Reply-To: <113487@nixpkgs.nixlore.dev>
References: <113487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113487#issuecomment-780794334
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test mariadb-galera-mariabackup mariadb-galera-rsync
@GrahamcOfBorg test mysql mysql-autobackup mysql-backup mysql-replication
