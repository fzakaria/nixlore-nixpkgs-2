From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: mruby-3.0.0: 9 advisories [9.8]
Date: Sat, 23 Apr 2022 15:46:29 +0000
Message-ID: <166674.c1107523758@nixpkgs.nixlore.dev>
In-Reply-To: <166674@nixpkgs.nixlore.dev>
References: <166674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166674#issuecomment-1107523758
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-0890: 3.0.0 not vulnerable. This looks like the fibers support not being sufficiently updated for the aforementioned 3.1.0 calling convention changes. Tested personally.
