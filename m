From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: apply autoPatchelfHook only in Linux
Date: Sun, 11 Oct 2020 08:25:06 +0000
Message-ID: <100212.c706669500@nixpkgs.nixlore.dev>
In-Reply-To: <100212@nixpkgs.nixlore.dev>
References: <100212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100212#issuecomment-706669500
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uggh, I didn't know the sbt distribution contains pre-built binaries.  I'm surprised this doesn't break on aarch64 (we install the x86_64 one).
