From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: follow-up to the closure reduction PR
Date: Sun, 25 Oct 2020 11:43:08 +0000
Message-ID: <101598.c716134221@nixpkgs.nixlore.dev>
In-Reply-To: <101598@nixpkgs.nixlore.dev>
References: <101598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101598#issuecomment-716134221
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if that is indeed what is preventing eval though. There is also the mysterious

> error: [json.exception.type_error.302] type must be string, but is null 

at the tail of that log..
