From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: 2019.3.46 -> 2020.2.43
Date: Sat, 22 Aug 2020 17:33:53 +0000
Message-ID: <95530.c678669267@nixpkgs.nixlore.dev>
In-Reply-To: <95530@nixpkgs.nixlore.dev>
References: <95530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95530#issuecomment-678669267
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've turned `doCheck` back on after making the following chages:

Fixed 1 test (CoatiSoftware/Sourcetrail#1073)
Disabled 5 tests regarding sample maven projects
