From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.2-rc6 -> 6.3-rc1
Date: Sat, 11 Mar 2023 14:12:57 +0000
Message-ID: <220544.c1464920601@nixpkgs.nixlore.dev>
In-Reply-To: <220544@nixpkgs.nixlore.dev>
References: <220544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220544#issuecomment-1464920601
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on a machine with 128G RAM, and got the same BTF failure.  I think it's just broken, not OOM.
