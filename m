From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cssutils: fix tests
Date: Fri, 14 Jan 2022 00:26:43 +0000
Message-ID: <154961.c1012639622@nixpkgs.nixlore.dev>
In-Reply-To: <154961@nixpkgs.nixlore.dev>
References: <154961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154961#issuecomment-1012639622
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures are broken on master
```
https://github.com/NixOS/nixpkgs/pull/154961

6 packages failed to build:
python310Packages.Nikola python310Packages.dnachisel python310Packages.flametree python310Packages.pygal python310Packages.weasyprint python310Packages.xml2rfc

4 packages built:
python310Packages.cssutils python310Packages.premailer python310Packages.pycaption python310Packages.tinycss
```
