From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.jwcrypto: 1.3.1 -> 1.4.2
Date: Wed, 05 Oct 2022 20:31:43 +0000
Message-ID: <194641.c1268941380@nixpkgs.nixlore.dev>
In-Reply-To: <194641@nixpkgs.nixlore.dev>
References: <194641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194641#issuecomment-1268941380
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2022-3102

The fix itself necessarily introduces a behaviour change, and beyond that the changes introduced in 1.4.0, 1.4.1 & 1.4.2 are fairly tiny.
