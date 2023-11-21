From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 1.31.0 -> 2.4.0
Date: Tue, 21 Nov 2023 23:27:06 +0000
Message-ID: <259824.c1821856089@nixpkgs.nixlore.dev>
In-Reply-To: <259824@nixpkgs.nixlore.dev>
References: <259824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259824#issuecomment-1821856089
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing backport due to 2 reasons:

- Major/breaking updates shouldn't be backported with caveats and this seems like one (but haven´t checked throughly/not familiar with this package)
- 23.05 is about to reach EOL and 23.11 has just been cut.
