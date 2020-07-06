From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.elasticsearch: 7.7.1 -> 7.8.0
Date: Mon, 06 Jul 2020 16:42:47 +0000
Message-ID: <92442.r443241981@nixpkgs.nixlore.dev>
In-Reply-To: <92442@nixpkgs.nixlore.dev>
References: <92442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92442#pullrequestreview-443241981
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92442
4 packages failed to build:
mailman-web python37Packages.hyperkitty python37Packages.mailman-web python38Packages.hyperkitty

10 packages built:
elasticsearch-curator python27Packages.elasticsearch python27Packages.elasticsearchdsl python27Packages.flask_elastic python37Packages.elasticsearch python37Packages.elasticsearchdsl python37Packages.flask_elastic python38Packages.elasticsearch python38Packages.elasticsearchdsl python38Packages.flask_elastic
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
