From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cryptpad
Date: Sat, 09 Dec 2023 12:42:20 +0000
Message-ID: <217231.c1848399281@nixpkgs.nixlore.dev>
In-Reply-To: <217231@nixpkgs.nixlore.dev>
References: <217231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217231#issuecomment-1848399281
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it was removed because there weren't enough maintainers

Not quite true: it was removed because they had a strong dependency on out-of-date software. [Which was eventually tackled](https://github.com/cryptpad/cryptpad/pull/989).

Now, there is an ongoing effort to re-introduce it in `nixpkgs`: https://github.com/NixOS/nixpkgs/pull/251687 .
