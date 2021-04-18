From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear, simgear: 2020.4.{4,6} -> 2020.4.8
Date: Sun, 18 Apr 2021 14:50:31 +0000
Message-ID: <119763.c822003595@nixpkgs.nixlore.dev>
In-Reply-To: <119763@nixpkgs.nixlore.dev>
References: <119763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119763#issuecomment-822003595
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently noticed that `lzma` was replaced with `xz` which says it is compatible. You should replace `lzma` and evaluation will be fixed I'm guessing.
