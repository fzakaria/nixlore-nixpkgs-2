From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.1.0 -> 1.2.0
Date: Sun, 07 Mar 2021 16:29:59 +0000
Message-ID: <115305.c792306244@nixpkgs.nixlore.dev>
In-Reply-To: <115305@nixpkgs.nixlore.dev>
References: <115305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115305#issuecomment-792306244
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
18 packages updated:
metasrht mirage python38Packages.cairocffi (1.1.0 → 1.2.0) python3.8-CairoSVG python3.8-graphite-api python3.8-graphite-web python3.8-influxgraph python3.8-pygal python3.8-weasyprint python3.8-xml2rfc python39Packages.cairocffi (1.1.0 → 1.2.0) python3.9-CairoSVG python3.9-graphite-api python3.9-graphite-web python3.9-influxgraph python3.9-pygal qtile xml2rfc

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/rev-d1dc02322ae15ec34be233d1f84d600c9c939101/build.nix
17 packages built:
mirage-im python38Packages.cairocffi python38Packages.cairosvg python38Packages.graphite-web python38Packages.graphite_api python38Packages.influxgraph python38Packages.pygal python38Packages.weasyprint xml2rfc python39Packages.cairocffi python39Packages.cairosvg python39Packages.graphite-web python39Packages.graphite_api python39Packages.influxgraph python39Packages.pygal qtile sourcehut.metasrht
```
