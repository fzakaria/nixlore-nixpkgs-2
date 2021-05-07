From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Fix darwin build
Date: Fri, 07 May 2021 08:50:57 +0000
Message-ID: <120936.c834183931@nixpkgs.nixlore.dev>
In-Reply-To: <120936@nixpkgs.nixlore.dev>
References: <120936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120936#issuecomment-834183931
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Interesting - only `rq` fails to build on my machine when I run `nixpkgs-review`. Can you check the error log for `v8`? Maybe it's related to macOS version or something temporarily broken in `master`?
