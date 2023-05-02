From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-cli: 0.31.0 -> 0.32.2, enable (most) unittests
Date: Tue, 02 May 2023 10:59:03 +0000
Message-ID: <227880.c1531272500@nixpkgs.nixlore.dev>
In-Reply-To: <227880@nixpkgs.nixlore.dev>
References: <227880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227880#issuecomment-1531272500
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar CI is still waiting on `aarch64-darwin` but since tests are now Linux-only it should just skip when it gets around to it? `x86_64-darwin` correctly skipped.
