From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: minor improvements to implement worker-support
Date: Mon, 29 Nov 2021 17:39:27 +0000
Message-ID: <140979.rc758592434@nixpkgs.nixlore.dev>
In-Reply-To: <140979.rc757806319@nixpkgs.nixlore.dev>
References: <140979@nixpkgs.nixlore.dev> <140979.rc757806319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140979#discussion_r758592434
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/0002-Expose-generic-worker-as-binary-under-NixOS.patch b/pkgs/servers/matrix-synapse/0002-Expose-generic-worker-as-binary-under-NixOS.patch
> @@ -0,0 +1,43 @@
> +From 3089758015c64cc1e6788793c4fe40a0e1783457 Mon Sep 17 00:00:00 2001
> +From: Maximilian Bosch <maximilian@mbosch.me>
> +Date: Tue, 5 Oct 2021 22:33:12 +0200
> +Subject: [PATCH 2/2] Expose generic worker as binary under NixOS

Let's see: https://github.com/matrix-org/synapse/pull/11449
