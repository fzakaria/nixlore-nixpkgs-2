From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [22.05] python3Packages: fix vulnerabilities or mark insecure
Date: Thu, 30 Jun 2022 15:14:35 +0000
Message-ID: <178621.c1171346631@nixpkgs.nixlore.dev>
In-Reply-To: <178621@nixpkgs.nixlore.dev>
References: <178621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178621#issuecomment-1171346631
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should only backport this, if we backport the PRs that fix the fallout from it at the same time, e.g. #178728
