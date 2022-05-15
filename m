From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopenssl: mark broken on aarch64-darwin
Date: Sun, 15 May 2022 17:57:32 +0000
Message-ID: <172397.c1126987174@nixpkgs.nixlore.dev>
In-Reply-To: <172397@nixpkgs.nixlore.dev>
References: <172397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172397#issuecomment-1126987174
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This led to `ansible` being unavailable in all available Python package sets on Apple M1.
