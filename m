From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Tue, 30 Nov 2021 19:32:50 +0000
Message-ID: <147506.rc759597696@nixpkgs.nixlore.dev>
In-Reply-To: <147506.patch.ab042d645275@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev> <147506.patch.ab042d645275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#discussion_r759597696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/prometheus_exporter_version b/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/prometheus_exporter_version
> @@ -0,0 +1 @@
> +0.5.0

It is not very obvious why we need this file. Could it be also generated on the fly?
