From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Tue, 13 Oct 2020 17:03:39 +0000
Message-ID: <94049.rc504118505@nixpkgs.nixlore.dev>
In-Reply-To: <94049.rc494293215@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.rc494293215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r504118505
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15824,24 +15824,24 @@ in
>          src = fetchFromGitHub {

@CajuM sorry for the long wait. This diff is just as good. Please commit it, and please mention near every override why it is needed.
