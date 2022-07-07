From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Thu, 07 Jul 2022 14:35:38 +0000
Message-ID: <128464.rc915950228@nixpkgs.nixlore.dev>
In-Reply-To: <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r915950228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, libxslt
> +, openldap
> +, pkg-config
> +, polkit
> +, systemd
> +, xmlto
> +}:
> +# doc-related (--disable-doc): docbook_xml_dtd_412 docbook_xml_dtd_42 docbook_xml_dtd_43 docbook_xsl libxslt xmlto

I am not sure what that comment is supposed to tell me
