From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 11:30:12 +0000
Message-ID: <105007.rc530963933@nixpkgs.nixlore.dev>
In-Reply-To: <105007.patch.2bb9e7c18a6b@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev> <105007.patch.2bb9e7c18a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#discussion_r530963933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -0,0 +1,84 @@
> [...]
> +
> +  ERL_INCLUDE_PATH="${erlang}/lib/erlang/usr/include";
> +}
> +```
> +
> +#### Building in a Shell (for Mix Projects) {building-in-a-shell}
> +
> +Using a `shell.nix` as described (see <xref linkend="creating-a-shell"/>) should just work.

Does xref still works?
```suggestion
Using a `shell.nix` as described (see <xref linkend="creating-a-shell"/>) should just work.
```
