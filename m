From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] tensile: 5.4.2 -> 5.4.3
Date: Sat, 06 May 2023 20:18:20 +0000
Message-ID: <218901.c1537216242@nixpkgs.nixlore.dev>
In-Reply-To: <218901@nixpkgs.nixlore.dev>
References: <218901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218901#issuecomment-1537216242
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @superherointj! Have you tracked down the problem with the failing tests? 

No.

> For some reason the tests pass ok for me on one machine, but not on another.

My host that fails is a Ryzen 5950x, failure only happens at staging, re-tested today, master builds fine.

Logs: https://termbin.com/eahzi

> It passes on my intel-cpu laptop, but fails on my amd-cpu desktop... I have a hard time believing it's a CPU difference. I'm pretty sure there's some other issue going on, but I also can't find any other reason confused.

Sorry for not being of help.
