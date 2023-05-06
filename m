From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] tensile: 5.4.2 -> 5.4.3
Date: Sat, 06 May 2023 16:45:31 +0000
Message-ID: <218901.c1537179452@nixpkgs.nixlore.dev>
In-Reply-To: <218901@nixpkgs.nixlore.dev>
References: <218901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218901#issuecomment-1537179452
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @superherointj! Have you tracked down the problem with the failing tests? For some reason the tests pass ok for me on one machine, but not on another.

It passes on my intel-cpu laptop, but fails on my amd-cpu desktop... I have a hard time believing it's a CPU difference. I'm pretty sure there's some other issue going on, but I also can't find any other reason 😕.
