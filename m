From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce `types.anything`
Date: Tue, 15 Sep 2020 19:09:09 +0000
Message-ID: <97119.rc488903634@nixpkgs.nixlore.dev>
In-Reply-To: <97119.rc487915024@nixpkgs.nixlore.dev>
References: <97119@nixpkgs.nixlore.dev> <97119.rc487915024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119#discussion_r488903634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -21,6 +21,16 @@
> [...]
>    <variablelist>
> +   <varlistentry>
> +    <term>
> +     <varname>types.anything</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      A type that accepts any value and merges attribute sets together.

Added an example now
