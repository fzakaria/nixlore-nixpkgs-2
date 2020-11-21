From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] notmuch: add vim plugin
Date: Sat, 21 Nov 2020 16:56:19 +0000
Message-ID: <104407.c731604941@nixpkgs.nixlore.dev>
In-Reply-To: <104407@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407#issuecomment-731604941
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's searching in paths (`RUBYLIB`) so indeed it's impure but wrapping solves that entirely.
