From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: re-enable AVX512 support
Date: Sun, 06 Sep 2020 20:48:05 +0000
Message-ID: <97306.c687897680@nixpkgs.nixlore.dev>
In-Reply-To: <97306@nixpkgs.nixlore.dev>
References: <97306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97306#issuecomment-687897680
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason I disabled it was the negative performance impact. Did you do you a benchmark on a AVX512 enabled CPU?
