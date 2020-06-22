From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 14:03:54 +0000
Message-ID: <91261.rc443581479@nixpkgs.nixlore.dev>
In-Reply-To: <91261.rc443527022@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.rc443527022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443581479
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
>    The options are named identically for all other display managers.
>    </para>
>   </simplesect>
> + <simplesect xml:id="sec-x11--graphics-cards-intel">
> +  <title>Intel graphics drivers</title>
> +  <para>
> +   There are two choices for Intel graphics driver in X.org:

This is actually correct, but should capitalized: [Intel Graphics](https://en.wikipedia.org/wiki/Intel_HD_and_Iris_Graphics) is a trademark.
