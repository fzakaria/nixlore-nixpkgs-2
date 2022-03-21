From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64: have mips64el chips auto-detect abi=n64
Date: Mon, 21 Mar 2022 01:24:07 +0000
Message-ID: <161159.c1073402084@nixpkgs.nixlore.dev>
In-Reply-To: <161159@nixpkgs.nixlore.dev>
References: <161159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161159#issuecomment-1073402084
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: Unknown CPU type: mipsisa32r6

This is not expected to evaluate, as explained [here](https://github.com/NixOS/nixpkgs/pull/161158#discussion_r830702923) and [here](https://github.com/NixOS/nixpkgs/pull/161158#discussion_r830704344).
