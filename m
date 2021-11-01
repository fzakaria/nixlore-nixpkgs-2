From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Mon, 01 Nov 2021 16:23:36 +0000
Message-ID: <143967.r794400279@nixpkgs.nixlore.dev>
In-Reply-To: <143967@nixpkgs.nixlore.dev>
References: <143967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967#pullrequestreview-794400279
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Adding a whole new option is a bit of an overkill – an `overrideAttrs` would be enough, IMO, but this is a very reasonable change, nevertheless.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
