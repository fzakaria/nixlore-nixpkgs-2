From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Alternative lisp modules
Date: Mon, 25 Apr 2022 09:47:59 +0000
Message-ID: <170149.c1108340756@nixpkgs.nixlore.dev>
In-Reply-To: <170149@nixpkgs.nixlore.dev>
References: <170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170149#issuecomment-1108340756
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I guess if this renamed the current `lispPackages` to `lispPackagesLegacy` and added the new version side by side as new `lispPackages`, it would be a more readable diff in GitHub… then we can dropping the legacy after a few weeks of trying things out can be discussed separately, and will have a pure-removal easy to review diff)

Thank you for the suggestion, I will fix this later this evening. In the meantime the second commit itself contains only additions, https://github.com/NixOS/nixpkgs/pull/170149/commits/e18582b985ceb0c509874941c969b97efbe1233d, so you could look there if you want.
