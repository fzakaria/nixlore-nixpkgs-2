From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Random python fixes
Date: Wed, 20 Apr 2022 02:08:18 +0000
Message-ID: <169382.c1103377653@nixpkgs.nixlore.dev>
In-Reply-To: <169382@nixpkgs.nixlore.dev>
References: <169382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169382#issuecomment-1103377653
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.kaldi-active-grammar`'s only dependant is `dragonfly` which doesn't build, patches to fix that [here](https://gist.github.com/ckiee/9421b8159da2e6269414b54d4cec883f).
