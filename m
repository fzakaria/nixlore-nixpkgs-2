From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_1_1: use less
Date: Fri, 21 Oct 2022 07:33:28 +0000
Message-ID: <196906.rc1001463085@nixpkgs.nixlore.dev>
In-Reply-To: <196906.rc1000507455@nixpkgs.nixlore.dev>
References: <196906@nixpkgs.nixlore.dev> <196906.rc1000507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196906#discussion_r1001463085
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/openssl3.patch b/pkgs/development/libraries/cyrus-sasl/openssl3.patch
> @@ -0,0 +1,196 @@
> +From 455417ad5d7da87d22590942a433939bdff986ca Mon Sep 17 00:00:00 2001

It's three commits https://github.com/cyrusimap/cyrus-sasl/commit/887dbc0435056ec58ee48c4d803f110ade1e4c39, https://github.com/cyrusimap/cyrus-sasl/commit/dfaa62392e7caecc6ecf0097b4d73738ec4fc0a8 and https://github.com/cyrusimap/cyrus-sasl/commit/c2bd3afbca57f176d8c650670ce371444bb7fcc0
