From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manpages: Explain nixos-rebuild -I option and how to build manpages
Date: Sat, 10 Dec 2022 18:19:18 +0000
Message-ID: <205311.rc1045118625@nixpkgs.nixlore.dev>
In-Reply-To: <205311.rc1045096713@nixpkgs.nixlore.dev>
References: <205311@nixpkgs.nixlore.dev> <205311.rc1045096713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205311#discussion_r1045118625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -647,6 +647,20 @@
> [...]
> 
> +   <varlistentry>
> +    <term>
> +     <envar>NIX_PATH</envar>
> +    </term>
> +    <listitem>
> +     <para>
> +      A colon-separated list of directories used to look up Nix expressions enclosed in angle brackets (i.e., &lt;nixpkgs&gt;). Example

Done
