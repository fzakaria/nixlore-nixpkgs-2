From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Sun, 06 Dec 2020 02:37:49 +0000
Message-ID: <105021.rc536938512@nixpkgs.nixlore.dev>
In-Reply-To: <105021.rc532992545@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.rc532992545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r536938512
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
> @@ -0,0 +1,159 @@
> [...]
> +};
> +</programlisting>
> +```
> +
> +In ["buildBowerComponents" example](#ex-buildBowerComponents) the following arguments are of special significance to the function:
> +
> +```{=docbook}
> +  <para>

The indentation came from copying and pasting the original docbook source in.
I have removed the indentation and the extra para block.
