From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: mruby-3.0.0: 5 advisories [9.1]
Date: Fri, 22 Apr 2022 21:20:37 +0000
Message-ID: <160679.c1106875786@nixpkgs.nixlore.dev>
In-Reply-To: <160679@nixpkgs.nixlore.dev>
References: <160679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160679#issuecomment-1106875786
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-0525: 3.0.0 not vulnerable. Bug is in keyword argument support of (unreleased) 3.1.0 which is quite different from 3.0.0's implementation. Tested personally.
