From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: mruby-3.0.0: 5 advisories [9.1]
Date: Sat, 23 Apr 2022 11:46:34 +0000
Message-ID: <160679.c1107458281@nixpkgs.nixlore.dev>
In-Reply-To: <160679@nixpkgs.nixlore.dev>
References: <160679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160679#issuecomment-1107458281
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-0481: 3.0.0 not vulnerable. Issue is in function added for ruby 3.0 keyword argument support, which hasn't made it into a release yet. Tested personally.
 - CVE-2022-0326: 3.0.0 not vulnerable. Again, issue is in function added for ruby 3.0 keyword argument support, which hasn't made it into a release yet. Tested personally.
