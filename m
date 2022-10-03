From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 03 Oct 2022 09:09:12 +0000
Message-ID: <189807.rc985546884@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc985514693@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc985514693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r985546884
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/package.json b/pkgs/servers/monitoring/uptime-kuma/package.json
> @@ -0,0 +1,166 @@
> +{

I think it is necessary yes, it won't build if I remove them
