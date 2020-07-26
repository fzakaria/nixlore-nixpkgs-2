From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysqlconnectorcpp: 8.0.20 -> 8.0.21
Date: Sun, 26 Jul 2020 08:02:18 +0000
Message-ID: <93362.c663955752@nixpkgs.nixlore.dev>
In-Reply-To: <93362@nixpkgs.nixlore.dev>
References: <93362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93362#issuecomment-663955752
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay:

* https://dev.mysql.com/doc/relnotes/connector-cpp/en/news-8-0-21.html
* https://github.com/mysql/mysql-connector-cpp/compare/8.0.20...8.0.21
* CMake changes look okay
* We still use vendored RapidJSON

Previous bump: https://github.com/NixOS/nixpkgs/pull/87045
