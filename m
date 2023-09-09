From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix fontconfig error on darwin
Date: Sat, 09 Sep 2023 10:15:44 +0000
Message-ID: <207348.c1712476484@nixpkgs.nixlore.dev>
In-Reply-To: <207348@nixpkgs.nixlore.dev>
References: <207348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207348#issuecomment-1712476484
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `--set` with `--set-default` should do the trick for this use case. Would you like to open a PR?
