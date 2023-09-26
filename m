From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Tue, 26 Sep 2023 10:27:22 +0000
Message-ID: <189950.rc1336993837@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.bfc07f6a1e22@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.bfc07f6a1e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1336993837
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/pywb.patch b/pkgs/tools/misc/pywb/pywb.patch

Could you please submit this patch upstream, and then fetch it with `fetchpatch`?
We'd also love to have an explanation of what it does and why it is needed. Something to the tune of "support updated jinja" i assume
