From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-move-transition: 2.3.0 -> 2.4.3
Date: Sun, 27 Jun 2021 15:40:12 +0000
Message-ID: <128270.rc659339648@nixpkgs.nixlore.dev>
In-Reply-To: <128270.patch.8049e17bcffe@nixpkgs.nixlore.dev>
References: <128270@nixpkgs.nixlore.dev> <128270.patch.8049e17bcffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128270#discussion_r659339648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/0001-Use-FindLibobs.cmake.patch b/pkgs/applications/video/obs-studio/0001-Use-FindLibobs.cmake.patch
> @@ -18,9 +27,9 @@ index d116619..a1366ce 100644
>  +	"${LIBOBS_INCLUDE_DIR}/../UI/obs-frontend-api")
>  +
>   configure_file(${CMAKE_CURRENT_SOURCE_DIR}/version.h.in ${CMAKE_CURRENT_SOURCE_DIR}/version.h)
> -
> +

```suggestion

```
