From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Mon, 25 Jul 2022 10:33:28 +0000
Message-ID: <180327.c1193870773@nixpkgs.nixlore.dev>
In-Reply-To: <180327@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#issuecomment-1193870773
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe we will move `if [ "$linkerOutput" != "/dev/null" ]; then` to the staging branch in separate PR?

Have you encountered issues other than qt regarding this change?
