From: "evil5519" <evil5519@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptomator: 1.6.14 -> 1.8.0
Date: Fri, 05 May 2023 23:33:08 +0000
Message-ID: <229950.rc1186556567@nixpkgs.nixlore.dev>
In-Reply-To: <229950.rc1185810520@nixpkgs.nixlore.dev>
References: <229950@nixpkgs.nixlore.dev> <229950.rc1185810520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229950#discussion_r1186556567
X-GitHub-Login: evil5519
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "1.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "cryptomator";
>      repo = "cryptomator";
>      rev = version;
> -    sha256 = "sha256-ArOYL3xj2HiXXu1Bymd5mciMsmikCDvxr5M3LMqZgYA=";
> +    sha256 = "sha256-2nCaSL7OlS9f+PZPh0YiMvnjOaAqlQimkKWDSjSP+bQ=";

Agree, can we request orgborg to review it one more time just in case it changes?
