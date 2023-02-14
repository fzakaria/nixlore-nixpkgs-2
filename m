From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages3.gdtoolkit: fixup loose lark dependency
Date: Tue, 14 Feb 2023 16:09:44 +0000
Message-ID: <216280.c1429997922@nixpkgs.nixlore.dev>
In-Reply-To: <216280@nixpkgs.nixlore.dev>
References: <216280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216280#issuecomment-1429997922
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added #216329 which adds tests to gdtoolkit and splits off lark_0_8_0 (required to make the tests pass).
