From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: add some key reverse dependencies to `passthru.tests`
Date: Tue, 02 Aug 2022 19:25:35 +0000
Message-ID: <184650.c1203123445@nixpkgs.nixlore.dev>
In-Reply-To: <184650@nixpkgs.nixlore.dev>
References: <184650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184650#issuecomment-1203123445
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's something that should be fixed, but not here. It's still a useful test on other platforms. Contents of `passthru.tests` aren't guaranteed to build on every known platform.
