From: "borkdude" <borkdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graalvm-ce: 20.3.0 -> 21.0.0
Date: Fri, 05 Feb 2021 15:29:14 +0000
Message-ID: <112042.c774102874@nixpkgs.nixlore.dev>
In-Reply-To: <112042@nixpkgs.nixlore.dev>
References: <112042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112042#issuecomment-774102874
X-GitHub-Login: borkdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think clj-kondo and babashka work with 21.0.0 and from then on upgrading GraalVM shouldn't be so painful anymore, hopefully. The problem I'm currently still inspecting with 21.0.0 is the slightly larger image size, but I'm planning to upgrade within the next couple of weeks.
