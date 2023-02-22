From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.6 -> 1.9.7, remove inactive maintainer
Date: Wed, 22 Feb 2023 10:11:20 +0000
Message-ID: <217244.c1439750041@nixpkgs.nixlore.dev>
In-Reply-To: <217244@nixpkgs.nixlore.dev>
References: <217244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217244#issuecomment-1439750041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All commits over the last year or so where done by other people, also the person is no that active, so we should just be honest to ourselves that hedgedoc has not that person as a maintainer.

```
$ git lg --author=WilliButz
* 4f61987758d - (3 months ago) discourse: 2.9.0.beta12 -> 2.9.0.beta14 - WilliButz
* 514fecc96d8 - (5 months ago) weechatScripts.wee-slack: 2.8.0 -> 2.9.0 - WilliButz
* e2a322b3cdd - (8 months ago) nixos/gitlab: fix registry.issuer setting - WilliButz
* fbaae549326 - (8 months ago) Merge pull request #170947 from dpausp/gitlab-registry-cert-fix-path-condition - WilliButz
* 50dff7c678c - (8 months ago) atlassian-jira: 8.22.2 -> 8.22.4 - WilliButz
* 962b349555f - (1 year, 5 months ago) Merge pull request #138468 from Ma27/bump-hedgedoc - WilliButz
* 94b2848559b - (1 year, 9 months ago) Merge pull request #91663 from mweinelt/kea-exporter - WilliButz
* 64f46d44d4a - (1 year, 9 months ago) Merge pull request #122732 from Ma27/jiq - WilliButz
* 0432a81670e - (1 year, 9 months ago) hedgedoc: 1.8.0 -> 1.8.2 - WilliButz
* 0a27a76b273 - (1 year, 10 months ago) hedgedoc: 1.7.2 -> 1.8.0 - WilliButz
* a2adfae0364 - (1 year, 10 months ago) Merge pull request #121599 from Ma27/knot-exporter-patch - WilliButz
* 674cea17a79 - (1 year, 10 months ago) Merge pull request #120492 from SuperSandro2000/prometheus-unbound-exporter - WilliButz
* 19a73dc1747 - (1 year, 11 months ago) Merge pull request #116969 from Ma27/privacyidea-3.5 - WilliButz
* 9fb26cf0c8c - (1 year, 11 months ago) Merge pull request #116829 from andir/grafana - WilliButz
* 51f34b22f2a - (1 year, 11 months ago) Merge pull request #116145 from r-ryantm/auto-update/grafana-loki - WilliButz
* 3971cda05fd - (1 year, 11 months ago) Merge pull request #116037 from petabyteboy/feature/jitsi-exporter - WilliButz
* 52fa5e9612f - (1 year, 11 months ago) prometheus-jitsi-exporter: reference vm test - WilliBut
....
```
