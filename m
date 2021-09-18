From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 6.7 -> 6.8
Date: Sat, 18 Sep 2021 18:41:09 +0000
Message-ID: <138063.c922353926@nixpkgs.nixlore.dev>
In-Reply-To: <138063@nixpkgs.nixlore.dev>
References: <138063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138063#issuecomment-922353926
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt a bunch of packages that import `texinfo` directly and found only two extra failures: `fwknop` and `iksemel`. Left both on `6.7`. I think we are ready for `staging`.
