From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: disable `bash-malloc` everywhere, not just on `musl`
Date: Sun, 20 Aug 2023 16:30:51 +0000
Message-ID: <250128.c1685325012@nixpkgs.nixlore.dev>
In-Reply-To: <250128@nixpkgs.nixlore.dev>
References: <250128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250128#issuecomment-1685325012
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should test to see if a system with a hardened malloc is affected by this.
