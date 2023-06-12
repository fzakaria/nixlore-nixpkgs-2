From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: stub out epub manuals
Date: Mon, 12 Jun 2023 15:41:52 +0000
Message-ID: <237237.rc1226869519@nixpkgs.nixlore.dev>
In-Reply-To: <237237.patch.3edc20aa55f7@nixpkgs.nixlore.dev>
References: <237237@nixpkgs.nixlore.dev> <237237.patch.3edc20aa55f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237237#discussion_r1226869519
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -267,19 +267,41 @@ in rec {
> [...]
> +            <title>Temporarily unavailable</title>
> +            <para>
> +              The NixOS manual is currently not available in ePub format,
> +              please use the <link xlink:href="https://nixos.org/nixos/manual">HTML manual</link>
> +              instead.
> +            </para>
> +            <para>
> +              If you've used the ePub manual in the past and it has been useful to you, please

```suggestion
              The NixOS manual is currently not available in EPUB format,
              please use the <link xlink:href="https://nixos.org/nixos/manual">HTML manual</link>
              instead.
            </para>
            <para>
              If you've used the EPUB manual in the past and it has been useful to you, please
```
