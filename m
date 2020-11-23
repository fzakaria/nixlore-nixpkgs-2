From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamomacore: remove as unmaintained
Date: Mon, 23 Nov 2020 21:15:35 +0000
Message-ID: <104446.r536850794@nixpkgs.nixlore.dev>
In-Reply-To: <104446@nixpkgs.nixlore.dev>
References: <104446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104446#pullrequestreview-536850794
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/ossia/i-score redirects to https://github.com/ossia/score which is **totally alive** (last commit is 11 hours ago).

I suggest renaming `i-score` to `ossia-score` and updating it to latest version (which does not seem to require jamomacore).

Then we can drop the `jamomacore`.
