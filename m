From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Mon, 08 Aug 2022 23:37:57 +0000
Message-ID: <185719.rc940750620@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#discussion_r940750620
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -34,6 +34,7 @@ lpty,,,,,,
>  lrexlib-gnu,,,,,,
>  lrexlib-pcre,,,,,,vyp
>  lrexlib-posix,,,,,,
> +lsqlite3complete,,,,,,

could you add yourself as maintainer here ? (last column) . Rerunning the update script will update the meta.maintainers key of lsqlite3complete but it's probably faster to update it manually here https://github.com/NixOS/nixpkgs/pull/185719/files#diff-5907dc7a16a18d3c7ce0d98e89c9c340d2fd2686e20a1592371bb1bb11b3ba89R1036
