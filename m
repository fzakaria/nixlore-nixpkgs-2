From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 110: mruby-3.0.0: 3 advisories [9.8]
Date: Fri, 22 Apr 2022 20:51:28 +0000
Message-ID: <155337.c1106850714@nixpkgs.nixlore.dev>
In-Reply-To: <155337@nixpkgs.nixlore.dev>
References: <155337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155337#issuecomment-1106850714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-0080: 3.0.0 **vulnerable**. Tested personally.
 - CVE-2021-4110: 3.0.0 **vulnerable**. Tested personally.
 - CVE-2021-4188: 3.0.0 not vulnerable, despite the misleading issue description. Version with issue is 6de0fcb which didn't have an updated internal version string. Tested personally.
