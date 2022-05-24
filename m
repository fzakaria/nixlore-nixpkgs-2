From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pine64: init
Date: Tue, 24 May 2022 21:02:59 +0000
Message-ID: <173819.c1136429449@nixpkgs.nixlore.dev>
In-Reply-To: <173819@nixpkgs.nixlore.dev>
References: <173819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173819#issuecomment-1136429449
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are a maintenance burden that should be better served by external repositories.

+1

In hindsight, I think this PR risks fragmentation. I'll:
* close this PR
* work towards a plain boot in Mobile NixOS
* work on upstreaming the community kernel (starting small... https://lore.kernel.org/linux-mtd/28d3925a-983a-fcb8-19af-6e6baf892d53@tom-fitzhenry.me.uk/T/#m93bdb1b78220332709204bc040af6ffe0b248f13 )
