From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mariadb: 10.5.11 -> 10.6.3, mariadb-galera: 26.4.8 -> 26.4.9, libmysqlclient: 3.1.13 -> 3.2.3
Date: Thu, 12 Aug 2021 05:01:21 +0000
Message-ID: <132916.c897349841@nixpkgs.nixlore.dev>
In-Reply-To: <132916@nixpkgs.nixlore.dev>
References: <132916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132916#issuecomment-897349841
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 by default the galera plugin only supports asio 1.10.8 - https://github.com/codership/galera/commit/ec18fa64db2d1ffda9b8da3d9975f62858fe40ef
