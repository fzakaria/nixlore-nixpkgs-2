From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libtmux: fix disabledTestPaths in darwin
Date: Thu, 16 Mar 2023 16:24:31 +0000
Message-ID: <221506.c1472297669@nixpkgs.nixlore.dev>
In-Reply-To: <221506@nixpkgs.nixlore.dev>
References: <221506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221506#issuecomment-1472297669
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `test_capture_pane_start` is flaky.
