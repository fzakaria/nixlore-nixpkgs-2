From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 14 Oct 2022 19:54:08 +0000
Message-ID: <185169.rc996090500@nixpkgs.nixlore.dev>
In-Reply-To: <185169.rc950371044@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.rc950371044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r996090500
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
> @@ -1,22 +1,35 @@
> [...]
>      };
>      "2.8" = {
>        kafkaVersion = "2.8.1";
>        scalaVersion = "2.13";
>        sha256 = "0fgil47hxdnc374k0p9sxv6b163xknp3pkihv3r99p977czb1228";
>        jre = jre11;
>      };
> +

done
