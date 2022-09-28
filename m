From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.elastic-transport: init at 8.4.0; python3Packages.elasticsearch: 7.16.3 -> 8.4.2
Date: Wed, 28 Sep 2022 15:59:05 +0000
Message-ID: <192340.c1261122992@nixpkgs.nixlore.dev>
In-Reply-To: <192340@nixpkgs.nixlore.dev>
References: <192340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192340#issuecomment-1261122992
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192340` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- elasticsearch-curator
- mailman-web
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.elasticsearchdsl (python310Packages.elasticsearch-dsl)
- python310Packages.flask_elastic
- python39Packages.elasticsearchdsl (python39Packages.elasticsearch-dsl)
- python39Packages.flask_elastic
- python39Packages.parsedmarc

  5 packages built:

- archivy
- python310Packages.elastic-transport
- python310Packages.elasticsearch
- python39Packages.elastic-transport
- python39Packages.elasticsearch
