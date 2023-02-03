From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stork: 1.5.0 -> 1.6.0
Date: Fri, 03 Feb 2023 07:40:24 +0000
Message-ID: <214313.rc1095441070@nixpkgs.nixlore.dev>
In-Reply-To: <214313.patch.7cf57324c6c2@nixpkgs.nixlore.dev>
References: <214313@nixpkgs.nixlore.dev> <214313.patch.7cf57324c6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214313#discussion_r1095441070
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stork/default.nix b/pkgs/applications/misc/stork/default.nix
> @@ -9,13 +9,13 @@
> [...]
>      owner = "jameslittle230";
>      repo = "stork";
>      rev = "v${version}";
> -    sha256 = "sha256-4aNY66y4dY+/MsZZGb5GBIlpZI+bAySff9+BEQUlx9M=";
> +    sha256 = "sha256-qGcEhoytkCkcaA5eHc8GVgWvbOIyrO6BCp+EHva6wTw=";
>    };
>  
>    cargoSha256 = "sha256-XyFZSQylBetf9tJLaV97oHbpe0aBadEZ60NyyxK8lfo=";

```suggestion
  cargoSha256 = "sha256-a7ADTJ0VmKiZBr951JIAOSPWucsBl5JnM8eQHWssRM4=";
```
