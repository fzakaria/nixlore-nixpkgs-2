From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 6.0.0 -> 7.0.0
Date: Mon, 13 Feb 2023 21:21:54 +0000
Message-ID: <216225.c1428703880@nixpkgs.nixlore.dev>
In-Reply-To: <216225@nixpkgs.nixlore.dev>
References: <216225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216225#issuecomment-1428703880
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvd.nist.gov/vuln/detail/CVE-2023-25193

We should presumably backport https://github.com/harfbuzz/harfbuzz/commit/85be877925ddbf34f74a1229f3ca1716bb6170dc for stable.
