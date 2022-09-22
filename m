From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Thu, 22 Sep 2022 21:37:23 +0000
Message-ID: <190682.c1255579934@nixpkgs.nixlore.dev>
In-Reply-To: <190682@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#issuecomment-1255579934
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckiee Thanks for the review :-) I believe I've applied all of your suggested changes. 

> nixpkgs-fmt, not nixfmt.

When I run `nixpkgs-fmt` on this file it also splays out each of the non-Support args on their own line. Is that generally preferred? I wasn't sure so haven't added that commit yet but can do so.
