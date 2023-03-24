From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxkit: Fix building on Darwin
Date: Fri, 24 Mar 2023 14:40:37 +0000
Message-ID: <216466.rc1147676322@nixpkgs.nixlore.dev>
In-Reply-To: <216466.patch.e1f44d60926b@nixpkgs.nixlore.dev>
References: <216466@nixpkgs.nixlore.dev> <216466.patch.e1f44d60926b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216466#discussion_r1147676322
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/support-apple-11-sdk.patch b/pkgs/development/tools/misc/linuxkit/support-apple-11-sdk.patch

This patch is huge! Is there any way to avoid putting it in nixpkgs, for example by sending it upstream?
