From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Tue, 18 Jul 2023 17:13:02 +0000
Message-ID: <244152.rc1267084736@nixpkgs.nixlore.dev>
In-Reply-To: <244152.r1535534298@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.r1535534298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267084736
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/darwin/default.nix b/pkgs/applications/networking/browsers/chromium/darwin/default.nix
> @@ -0,0 +1,41 @@
> +{

Maybe we should add a chromium-bin instead, mirroring what we have for Firefox?
