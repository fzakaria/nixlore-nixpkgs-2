From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swayhide: init at 0.2.1
Date: Fri, 18 Nov 2022 19:18:53 +0000
Message-ID: <201793.r1186653539@nixpkgs.nixlore.dev>
In-Reply-To: <201793@nixpkgs.nixlore.dev>
References: <201793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201793#pullrequestreview-1186653539
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you actually tested this locally? There are basic errors (wrong syntax, wrong version) which should break evaluation and/or build.

The commit message also needs to be "swayhide: init at 0.2.1" with a colon, otherwise tooling will not properly process it.
