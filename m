From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Thu, 30 Jun 2022 18:48:22 +0000
Message-ID: <179522.rc911350699@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc909386508@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc909386508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r911350699
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -49,6 +61,6 @@ buildGo118Module rec {
>      description = "Container runtimes on MacOS with minimal setup";

@abiosoft
Is colima also targeted for linux/does it work on linux?

Edit: Works😃
