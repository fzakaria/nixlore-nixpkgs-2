From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.9 -> 1.11, add me as maintainer
Date: Fri, 18 Sep 2020 01:15:11 +0000
Message-ID: <97142.c694590547@nixpkgs.nixlore.dev>
In-Reply-To: <97142@nixpkgs.nixlore.dev>
References: <97142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97142#issuecomment-694590547
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the failing job has anything to do with libextractor. It's probably about pandoc and flakes (about `pandoc.x86_64-linux`, missing attr `x86_64-linux`).
