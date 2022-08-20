From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Sat, 20 Aug 2022 19:45:32 +0000
Message-ID: <172237.rc950734030@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.fc88e4cf7d4e@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.fc88e4cf7d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r950734030
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/configuration/bootloader-external.section.xml b/nixos/doc/manual/from_md/configuration/bootloader-external.section.xml
> @@ -0,0 +1,41 @@
> [...]
> +    and bootable entries.
> +  </para>
> +  <para>
> +    You can replace the built-in bootloader support with your own
> +    tooling using the <quote>external</quote> bootloader option.
> +  </para>
> +  <para>
> +    Imagine you have created a new packaged called FooBoot. FooBoot

package
