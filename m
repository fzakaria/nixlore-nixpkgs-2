From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 01 Jan 2021 00:44:32 +0000
Message-ID: <108063.rc550712494@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc550708312@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc550708312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550712494
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/anchors.nix b/doc/anchors.nix
> @@ -0,0 +1,32 @@
> +{

It might be sufficient to look for all the instances of `{#sec-name}`.
