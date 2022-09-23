From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.4 -> 7.0.5
Date: Fri, 23 Sep 2022 00:01:27 +0000
Message-ID: <192460.c1255671037@nixpkgs.nixlore.dev>
In-Reply-To: <192460@nixpkgs.nixlore.dev>
References: <192460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192460#issuecomment-1255671037
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle `tests/unit/memefficiency.tcl` is failing in ofborg, and `tests/unit/maxmemory.tcl` has been reported to fail https://github.com/NixOS/nixpkgs/issues/182088. Shall we disable them?
