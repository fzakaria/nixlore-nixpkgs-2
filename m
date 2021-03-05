From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] nextcloud: init at 21.0.0
Date: Fri, 05 Mar 2021 04:21:25 +0000
Message-ID: <115142.rc588023446@nixpkgs.nixlore.dev>
In-Reply-To: <115142.patch.da0234e2c602@nixpkgs.nixlore.dev>
References: <115142@nixpkgs.nixlore.dev> <115142.patch.da0234e2c602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115142#discussion_r588023446
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -12,7 +12,7 @@
>   </para>
>   <para>
>    The current default by NixOS is <package>nextcloud19</package> though it's recommended
> -  to upgrade to the latest version, <package>nextcloud20</package>.
> +  to upgrade to the latest version, <package>nextcloud21</package>.

Maybe the warning about updating to v21 from v19 should be added here?
