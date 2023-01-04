From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Wed, 04 Jan 2023 23:52:11 +0000
Message-ID: <208983.rc1061977770@nixpkgs.nixlore.dev>
In-Reply-To: <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1061977770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.xml b/nixos/modules/i18n/input-method/default.xml
> @@ -60,8 +60,8 @@
> 
>  <programlisting>

Maybe we could start marking these `language="nix nixos-module"`. Then we could re-add those links automatically.
