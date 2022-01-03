From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: support aarch64-linux
Date: Mon, 03 Jan 2022 00:30:45 +0000
Message-ID: <152277.c1003804781@nixpkgs.nixlore.dev>
In-Reply-To: <152277@nixpkgs.nixlore.dev>
References: <152277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152277#issuecomment-1003804781
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also taking a step back is this a self-hosted bootstrap issue?

Yeah, there is no aarch64-linux binary from crystal-lang for recent versions. (A test case was failing or flaky, don't remember much from that announcement) There is a binary available from alpine.
