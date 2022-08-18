From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmc: init at 5.63.0
Date: Thu, 18 Aug 2022 01:08:59 +0000
Message-ID: <181597.c1218836385@nixpkgs.nixlore.dev>
In-Reply-To: <181597@nixpkgs.nixlore.dev>
References: <181597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181597#issuecomment-1218836385
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I mean, it doesn't feel right to have a non-executable file in `bin`.
> 
> Sure, then I will move it to `share/cbmc` and wrap `goto-cc` to locate it.

Done
