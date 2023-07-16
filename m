From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Sun, 16 Jul 2023 22:56:36 +0000
Message-ID: <231940.rc1264759574@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1264721011@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1264721011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1264759574
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -191,6 +191,13 @@ list-id: configuration-variable-list
>  source: ../config-options.json
>  ```
>  
> +## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
> +
> +For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.

New [diagram](https://play.d2lang.com/?script=jFPBatxADL37Kx65tD0kue8hEPbUQ6EQ-gGztmwLbMloNGmWkn8vM7Z3bTaE3MZjPT299zTP0zRwHbJlB_yrgAV0QDxHpxHaYtQmDRQr4Fc54U8km6uBMv4BE1lUqYD3a9lRxY1PyfUr1c8p-_rlQtw_7cchqbWhCHqbsshIaNU-HGYDXUnr9S_FcmZJmiJ4nExfaSTxvfpNi53KzkKTQu7C4lpVwFGNltKYUT_FqbNi-Pb6mKLruL35bdrycn5J7CWAbbfVqmti5Ju44H1w5MTP3rN0YEFYfq7hhmv6aGgiaSIudn8w6Q3ljivyOA3cnuE9Zf0XtLYIGPKuQtJ4Iss3Zai4cO3l39AE3KVIdvct7hm9pzP-mnoJO3-y5fxa7pIFv0hZvfys8RXGF9zs-w1qmtshdJ1RN2tkKbLz8tCbz5JrldrICSSvbCp5j_CdHroHjKHuWQiPqAdNDR5BXv8otO_Vslkvc0j3T9i9UpJwys-x-h8AAP__&) :smile: :handshake:
