From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: 2.1.2 -> 2.1.3
Date: Wed, 16 Feb 2022 09:51:24 +0000
Message-ID: <160296.rc807739316@nixpkgs.nixlore.dev>
In-Reply-To: <160296.patch.e85a87ece1c9@nixpkgs.nixlore.dev>
References: <160296@nixpkgs.nixlore.dev> <160296.patch.e85a87ece1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160296#discussion_r807739316
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ginkgo/default.nix b/pkgs/development/tools/ginkgo/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "onsi";
>      repo = "ginkgo";
>      rev = "v${version}";
> -    sha256 = "sha256-/VJ1r1t/V2YkZGJUrJR3S6NPVP6EADIH9E6jmki8QRI=";
> +    sha256 = "sha256-q+m1NDl9zd6ueyBTzbzlvHIQyoIul5dAfUQ6UK4wlrc=";
>    };
>    vendorSha256 = "sha256-kMQ60HdsorZU27qoOY52DpwFwP+Br2bp8mRx+ZwnQlI=";

Does this not change at all?
