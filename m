From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxkit: Fix building on Darwin
Date: Wed, 17 May 2023 09:19:47 +0000
Message-ID: <216466.rc1196201356@nixpkgs.nixlore.dev>
In-Reply-To: <216466.rc1147676322@nixpkgs.nixlore.dev>
References: <216466@nixpkgs.nixlore.dev> <216466.rc1147676322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216466#discussion_r1196201356
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/support-apple-11-sdk.patch b/pkgs/development/tools/misc/linuxkit/support-apple-11-sdk.patch

Huge but fairly simple? I am not too shocked.
Could we fetchpatch it though and not store it in nixpkgs?
