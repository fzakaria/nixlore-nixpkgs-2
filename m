From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbfeeder: init at 1.0.8
Date: Mon, 11 Jul 2022 12:13:49 +0000
Message-ID: <180697.r1034237392@nixpkgs.nixlore.dev>
In-Reply-To: <180697@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697#pullrequestreview-1034237392
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 180697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rbfeeder

Don't have the antenna connected to verify results, but it starts and seems to work.

I dug into the darwin version and it seems to be properly b0rked right now, so it's up to you if you want to keep my suggestion. I may submit a patch and link it into the build one day.

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
