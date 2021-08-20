From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: remove
Date: Fri, 20 Aug 2021 05:59:23 +0000
Message-ID: <132216.c902452004@nixpkgs.nixlore.dev>
In-Reply-To: <132216@nixpkgs.nixlore.dev>
References: <132216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132216#issuecomment-902452004
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see much point in adding alias throws with the six month `go_1_*`/`buildGo1*{Module,Package}` cycle. This version has also been disabled for a further six months via `knownVulnerabilities`.
