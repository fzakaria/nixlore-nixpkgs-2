From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabcode: init at git-2020-05-13
Date: Mon, 13 Jul 2020 21:32:19 +0000
Message-ID: <92697.c657804243@nixpkgs.nixlore.dev>
In-Reply-To: <92697@nixpkgs.nixlore.dev>
References: <92697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92697#issuecomment-657804243
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some small nitpicks. I'm curious: Is there any real use-case for this already? What's your motivation in packaging this?

Thanks for reviewing this! Currently its mostly for playing around with it. But I hope that the library part can be reused in `zbar`, which would make it a lot more useful (because that includes image recognition / scanning capabilities).
