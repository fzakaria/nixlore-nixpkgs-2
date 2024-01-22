From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Mon, 22 Jan 2024 11:56:46 +0000
Message-ID: <258972.rc1461756463@nixpkgs.nixlore.dev>
In-Reply-To: <258972.rc1454962456@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.rc1454962456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1461756463
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz

Agreed, and I'll probably remember. But others might not, and this applies to all of nixpkgs, so adding it to CONTRIBUTING.md still makes sense, and poking glibc about having tarballs for their point releases will reduce the amount of work for applying glibc updates in general too.
