From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Fri, 02 Jun 2023 23:56:15 +0000
Message-ID: <234754.r1458608836@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#pullrequestreview-1458608836
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Built `opencv`, `openimageio`, `gegl` on macos 10.15 & nixos x86_64. Built `pkgsStatic` & `pkgsCross.aarch64-multiplatform` variants, x86_64.

Reviewed-by: risicle <risicle@users.noreply.github.com>
