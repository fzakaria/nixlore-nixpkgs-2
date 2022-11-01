From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: remove reliance of tests on git file transport
Date: Tue, 01 Nov 2022 19:18:03 +0000
Message-ID: <199015.c1298997434@nixpkgs.nixlore.dev>
In-Reply-To: <199015@nixpkgs.nixlore.dev>
References: <199015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199015#issuecomment-1298997434
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's easier to patch which can be dropped with the next buf release easily as it's already upstream. I can filter the ci file out in the patch, but it's also not like it really matters…
