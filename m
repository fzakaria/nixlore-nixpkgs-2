From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-backgroundremoval: reinit at 0.5.16
Date: Tue, 04 Apr 2023 18:44:58 +0000
Message-ID: <224180.rc1157636242@nixpkgs.nixlore.dev>
In-Reply-To: <224180.patch.d763075d5e57@nixpkgs.nixlore.dev>
References: <224180@nixpkgs.nixlore.dev> <224180.patch.d763075d5e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224180#discussion_r1157636242
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, obs-studio
> +, onnxruntime
> +, opencv
> +, git

```suggestion
```
