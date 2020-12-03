From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Link native-lisp directory into Mac app
Date: Thu, 03 Dec 2020 15:29:41 +0000
Message-ID: <103933.r544079693@nixpkgs.nixlore.dev>
In-Reply-To: <103933@nixpkgs.nixlore.dev>
References: <103933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103933#pullrequestreview-544079693
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reported this to the emacs BTS a while ago, but we couldn't come up with a good solution in code: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=43137

This seems like a much easier way to fix the problem. Let's do this, I think.

Reviewed-by: antifuchs <antifuchs@users.noreply.github.com>
