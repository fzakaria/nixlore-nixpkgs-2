From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Nix packages for Grafana plugins and allow declarative installation
Date: Wed, 30 Dec 2020 18:17:31 +0000
Message-ID: <107980.c752712916@nixpkgs.nixlore.dev>
In-Reply-To: <107980@nixpkgs.nixlore.dev>
References: <107980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107980#issuecomment-752712916
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test grafana
@ofborg build grafanaPlugins.grafana-clock-panel grafanaPlugins.grafana-piechart-panel grafanaPlugins.grafana-polystat-panel grafanaPlugins.grafana-worldmap-panel
