From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Mon, 01 Feb 2021 10:49:28 +0000
Message-ID: <106984.c770763472@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770763472
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In breaking news, @avdv may have found a patch to get things working on Clang7 which avoids the `bintools-wrapper` issue and possibly the `re2` thread_local issue as well. 🎉 

https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770754166
