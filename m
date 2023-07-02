From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: improve ABI name detection
Date: Sun, 02 Jul 2023 15:34:03 +0000
Message-ID: <210035.c1616704202@nixpkgs.nixlore.dev>
In-Reply-To: <210035@nixpkgs.nixlore.dev>
References: <210035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210035#issuecomment-1616704202
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, looks like the "real" fix is stuck here: https://github.com/python/cpython/pull/96001
