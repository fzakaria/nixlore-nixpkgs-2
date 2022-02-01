From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.multidict: 5.2.0 -> 6.0.2
Date: Tue, 01 Feb 2022 01:46:38 +0000
Message-ID: <156624.c1026399379@nixpkgs.nixlore.dev>
In-Reply-To: <156624@nixpkgs.nixlore.dev>
References: <156624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156624#issuecomment-1026399379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind looking into sanic?
```
       > Requirement already satisfied: httptools>=0.0.10 in /nix/store/lvd6xlag3f3a60lyc5sx9fn6ghbk5x0c-python3.9-httptools-0.3.0/lib/python3.9/site-packages (from sanic==21.12.1) (0.3.0)
       > ERROR: Could not find a version that satisfies the requirement multidict<6.0,>=5.0 (from sanic) (from versions: none)
       > ERROR: No matching distribution found for multidict<6.0,>=5.0
