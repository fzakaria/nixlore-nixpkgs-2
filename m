From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfuse: Fix fallout from #139480
Date: Mon, 25 Apr 2022 04:50:56 +0000
Message-ID: <170193.c1108075896@nixpkgs.nixlore.dev>
In-Reply-To: <170193@nixpkgs.nixlore.dev>
References: <170193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170193#issuecomment-1108075896
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we just merge 9af334d8fcd78bc33590f6b8e3b1ce52d6daf83d? I believe it fixes the issue since the basic eval test is not failing on 550162327f99a99e928739ca4d61a741b17653a2 [so far](https://github.com/NixOS/nixpkgs/runs/6151887717?check_suite_focus=true).
