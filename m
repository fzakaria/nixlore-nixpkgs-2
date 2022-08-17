From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Wed, 17 Aug 2022 11:32:38 +0000
Message-ID: <185838.c1217889230@nixpkgs.nixlore.dev>
In-Reply-To: <185838@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#issuecomment-1217889230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strawberry-graphql is mainly a python library, right? If it would be moved outside of pythonPackages it can no longer be used as a dependency.
