From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timidity: add enableVorbis option
Date: Fri, 07 Apr 2023 19:22:07 +0000
Message-ID: <201828.c1500572216@nixpkgs.nixlore.dev>
In-Reply-To: <201828@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828#issuecomment-1500572216
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the test doesn't work on aarch64-linux. Is it architecture dependent (int sizes?) or is there maybe some nondeterministic setting like automatic bitrate detection?
