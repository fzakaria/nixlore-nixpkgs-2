From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: Apply Darwin specific patch only on Darwin
Date: Mon, 13 Mar 2023 09:14:09 +0000
Message-ID: <220962.c1465770675@nixpkgs.nixlore.dev>
In-Reply-To: <220962@nixpkgs.nixlore.dev>
References: <220962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220962#issuecomment-1465770675
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is in principle less preferable to make a patch conditional. Does the patch break the builds on Linux?
