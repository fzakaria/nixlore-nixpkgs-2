From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Mon, 22 Aug 2022 02:37:09 +0000
Message-ID: <173225.r1079783551@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#pullrequestreview-1079783551
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Mostly comments that might or might not be important now (versioning and a location of an installed file), and that we certainly can fix later.

I'd disable the darwin platform right now, as it doesn't seem to build/run properly.

Reviewed-by: hzeller <hzeller@users.noreply.github.com>
