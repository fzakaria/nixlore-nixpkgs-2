From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.8.0
Date: Tue, 27 Oct 2026 15:06:01 +0000
Message-ID: <575637.rc4390356932@nixpkgs.nixlore.dev>
In-Reply-To: <575637.rc4388759540@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.rc4388759540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4390356932
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027150601.yWPJrq30rXz7oN3FdH3P6Ftm7XMHeuZC8kt8PHE1bBc@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> +{
> +  stdenv,
> +  fetchFromCodeberg,
> +  lib,

is there a document of nix packaging best practices that I can look through that might include this and other tips?
