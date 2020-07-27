From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 1.6.0 -> 1.7.0
Date: Mon, 27 Jul 2020 03:46:37 +0000
Message-ID: <93098.rc460631738@nixpkgs.nixlore.dev>
In-Reply-To: <93098.patch.1e70a95d45d3@nixpkgs.nixlore.dev>
References: <93098@nixpkgs.nixlore.dev> <93098.patch.1e70a95d45d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93098#discussion_r460631738
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
> @@ -35,8 +35,8 @@ let
>  in
>  {
>    spdlog_1 = generic {
> -    version = "1.6.0";
> -    sha256 = "15fn8nd9xj7wrxcg9n4fjffid790qg2m366rx2lq2fc9v9walrxs";
> +    version = "1.7.0";
> +    sha256 = "sha256:1ryaa22ppj60461hcdb8nk7jwj84arp4iw4lyw594py92g4vnx3j";

```suggestion
    sha256 = "1ryaa22ppj60461hcdb8nk7jwj84arp4iw4lyw594py92g4vnx3j";
```
nit
