From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: 1.14.14 -> 1.14.15, go_1_15: 1.15.7 -> 1.15.8
Date: Sat, 13 Feb 2021 23:53:32 +0000
Message-ID: <112066.c778695271@nixpkgs.nixlore.dev>
In-Reply-To: <112066@nixpkgs.nixlore.dev>
References: <112066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112066#issuecomment-778695271
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq huge changes like this should really go through staging!

Too tired to revert now, but I'll do that tomorrow if nobody else is faster. As it's a security-relevant thing, `staging-next` (and `staging-20.09` is the better choice here).
