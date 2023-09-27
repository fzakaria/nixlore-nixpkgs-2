From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kindletool: init at 1.6.5
Date: Wed, 27 Sep 2023 15:06:32 +0000
Message-ID: <257403.r1646911561@nixpkgs.nixlore.dev>
In-Reply-To: <257403@nixpkgs.nixlore.dev>
References: <257403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257403#pullrequestreview-1646911561
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while it seems to build without it, their build systems might be happier if it had `pkg-config`.

also why is this called `kindle-tool` instead of `kindletool`?
