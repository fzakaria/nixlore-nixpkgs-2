From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: disable darwin incompatible test
Date: Fri, 18 Mar 2022 18:21:17 +0000
Message-ID: <164731.c1072675890@nixpkgs.nixlore.dev>
In-Reply-To: <164731@nixpkgs.nixlore.dev>
References: <164731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164731#issuecomment-1072675890
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this did not resolve #163535 for me on `aarch64-darwin` (still waiting to see if the build for `x86_64-darwin` succeeds, but I doubt it will from previous tests I've run with this fix applied.)
