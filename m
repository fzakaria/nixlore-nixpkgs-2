From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: Refactor install process with autoPatchelfHook
Date: Wed, 19 Jan 2022 17:52:53 +0000
Message-ID: <154295.c1016717902@nixpkgs.nixlore.dev>
In-Reply-To: <154295@nixpkgs.nixlore.dev>
References: <154295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154295#issuecomment-1016717902
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

That was exactly my attempt. But the tests are run in a qemu virtual host, where we always get a fresh, unregistered version.
