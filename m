From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Sun, 19 Sep 2021 06:48:25 +0000
Message-ID: <138453.r758116577@nixpkgs.nixlore.dev>
In-Reply-To: <138453@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453#pullrequestreview-758116577
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for picking this up. There's a little bit more tidy up we can do now that codesign is a regular binary and not a shell script. I don't know of a good way to share suggestions for changes outside of modified files, so here's my version as a gist to compare to: https://gist.github.com/thefloweringash/032517aec4e929c41a85efb24b33e16c
