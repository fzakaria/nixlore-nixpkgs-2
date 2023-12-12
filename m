From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:41:41 +0000
Message-ID: <232490.rc1424010472@nixpkgs.nixlore.dev>
In-Reply-To: <232490.rc1369140915@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.rc1369140915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1424010472
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
> @@ -0,0 +1,7 @@
> +{ grafanaPlugin }:
> +
> +grafanaPlugin {
> +  pname = "netsage-sankey-panel";
> +  version = "1.1.0";
> +  zipHash = "sha256-cPBB9ksKhgnWbbo0C/vRHzsWk9Sh1hyh6h0AgwqaNKs=";

Done
