From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: 1.32.1 -> 1.38.0
Date: Tue, 08 Mar 2022 10:26:25 +0000
Message-ID: <163205.rc821527350@nixpkgs.nixlore.dev>
In-Reply-To: <163205.patch.4e30fddd2701@nixpkgs.nixlore.dev>
References: <163205@nixpkgs.nixlore.dev> <163205.patch.4e30fddd2701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163205#discussion_r821527350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -11,44 +11,46 @@
> [...]
> +  googleapisRev = "d4f3468ef85278428005ed555b3a85db91551ee6";
>    googleapis = fetchFromGitHub {
>      owner = "googleapis";
>      repo = "googleapis";
>      rev = googleapisRev;
> -    hash = "sha256:1xrnh77vb8hxmf1ywqsifzd39kylhbdyah0b0b9bm7nw0mnahssl";
> +    hash = "sha256-sIQVFQhE3Ae6ia45apzdgtwzglMM4hFZ8efNAhMO5ZY=";
> +

```suggestion
```
