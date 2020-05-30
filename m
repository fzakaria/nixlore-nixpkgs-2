From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Sat, 30 May 2020 19:00:46 +0000
Message-ID: <89209.rc432878960@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r432878960
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
> @@ -0,0 +1,167 @@
> [...]
> +<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="module-services-networking-yggdrasil">
> +  <title>Yggdrasil</title>
> +  <para>
> +    <emphasis>Source:</emphasis>
> +    <filename>modules/services/networking/yggdrasil/default.nix</filename>
> +  </para>
> +  <para>
> +    <emphasis>Upstream documentation:</emphasis>

FWIW, the [documentation](https://nixos.org/nixpkgs/manual/#chap-packages) of other modules in nixpkgs doesn't include an introduction to the project - it only deals with Nix-specific topics, which I think makes sense.
