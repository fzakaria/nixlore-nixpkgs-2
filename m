From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparse: add some key reverse-dependencies to `passthru.tests`
Date: Fri, 29 Sep 2023 18:17:44 +0000
Message-ID: <229186.c1741309665@nixpkgs.nixlore.dev>
In-Reply-To: <229186@nixpkgs.nixlore.dev>
References: <229186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229186#issuecomment-1741309665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was due to `pgadmin` being an alias for `pgadmin4`. Fixed in #257940.
