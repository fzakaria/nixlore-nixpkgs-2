From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: mruby-3.0.0: 5 advisories [9.1]
Date: Fri, 22 Apr 2022 23:45:37 +0000
Message-ID: <160679.c1107049112@nixpkgs.nixlore.dev>
In-Reply-To: <160679@nixpkgs.nixlore.dev>
References: <160679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160679#issuecomment-1107049112
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2021-46020: I don't *think* 3.0.0 is vulnerable as it doesn't implement the variant of `shift` that tries to coerce an argument to an integer.
