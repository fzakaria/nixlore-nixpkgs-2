From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 01 Jan 2024 19:49:58 +0000
Message-ID: <257733.rc1439077033@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1439077033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.md b/nixos/modules/services/web-apps/tachidesk-server.md
> @@ -0,0 +1,105 @@
> +# Tachidesk-server {#module-services-tachidesk-server}
> +
> +A free and open source manga reader server that runs extensions built for Tachiyomi.
> +
> +## Basic usage {#module-services-tachidesk-server-basic-usage}
> +
> +By default, the module will execute tachidesk-server backend and webUI by enabling the `tachidesk-server` service:

```suggestion
By default, the module will execute tachidesk-server backend and web ui:
```
