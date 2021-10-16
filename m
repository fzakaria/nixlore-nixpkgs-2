From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: add aarch64-linux to platforms
Date: Sat, 16 Oct 2021 21:49:18 +0000
Message-ID: <141915.rc730317716@nixpkgs.nixlore.dev>
In-Reply-To: <141915.patch.0b15a9997ce2@nixpkgs.nixlore.dev>
References: <141915@nixpkgs.nixlore.dev> <141915.patch.0b15a9997ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141915#discussion_r730317716
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -272,6 +275,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/actions/runner";
>      license = licenses.mit;
>      maintainers = with maintainers; [ veehaitch ];

Feel free to also add you as a maintainer 🙂
