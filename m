From: "rgnns" <rgnns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-format: init at 0.50400.0
Date: Wed, 13 Oct 2021 19:02:51 +0000
Message-ID: <141422.c942626699@nixpkgs.nixlore.dev>
In-Reply-To: <141422@nixpkgs.nixlore.dev>
References: <141422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141422#issuecomment-942626699
X-GitHub-Login: rgnns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns this package is different from `swiftformat`. This one is a completely different one and is maintained by apple while the other one is maintained by nicklockwood. One is not a fork of the other one and work very differently. A valid improvement later would be to adapt `swift` package to build for darwin architectures too, that does does include `swift-format` but is only currently available for linux.
