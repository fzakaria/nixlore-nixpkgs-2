From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Mon, 11 Apr 2022 07:25:47 +0000
Message-ID: <168196.rc847020013@nixpkgs.nixlore.dev>
In-Reply-To: <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev> <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#discussion_r847020013
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -1880,7 +1880,8 @@
>          <para>
>            <literal>services.xserver.desktopManager.xfce</literal> now
>            includes Xfce’s screen locker,
> -          <literal>xfce4-screensaver</literal>.
> +          <literal>xfce4-screensaver</literal> that is enabled by
> +          default.

can you link to the option to disable it explicitely?
