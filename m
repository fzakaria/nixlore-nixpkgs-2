From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.texinfoInteractive: fix build
Date: Sun, 02 Oct 2022 18:18:38 +0000
Message-ID: <193919.c1264703410@nixpkgs.nixlore.dev>
In-Reply-To: <193919@nixpkgs.nixlore.dev>
References: <193919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193919#issuecomment-1264703410
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `SKIP_TESTS` does not work, so I'll leave it with `XFAIL_TESTS` and make it conditional
