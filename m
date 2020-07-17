From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: update documentation
Date: Fri, 17 Jul 2020 07:40:10 +0000
Message-ID: <93308.rc456273282@nixpkgs.nixlore.dev>
In-Reply-To: <93308.patch.2d468be964c7@nixpkgs.nixlore.dev>
References: <93308@nixpkgs.nixlore.dev> <93308.patch.2d468be964c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93308#discussion_r456273282
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.xml b/nixos/modules/services/misc/matrix-synapse.xml
> @@ -171,17 +171,19 @@ Success!
>     option until a better solution for NixOS is in place.
>    </para>
>   </section>
> - <section xml:id="module-services-matrix-riot-web">
> -  <title>Riot Web Client</title>
> + <section xml:id="module-services-matrix-element-web">
> +  <title>Element (Riot) Web Client</title>

This is a bit confusing, I would say Element (formerly known as Riot).
