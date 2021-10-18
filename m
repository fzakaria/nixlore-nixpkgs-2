From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable oomd by default
Date: Mon, 18 Oct 2021 22:01:25 +0000
Message-ID: <142149.c946201827@nixpkgs.nixlore.dev>
In-Reply-To: <142149@nixpkgs.nixlore.dev>
References: <142149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142149#issuecomment-946201827
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would need release notes IMO. though I don't know the exact implementation and when it will take action

It is not enabled by default so this is not of concern; we were previously compiling it out entirely, which is what this pr changes.
