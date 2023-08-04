From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: 3.4.0 -> 3.4.1, mbedtls_2: 2.28.3 -> 2.28.4
Date: Fri, 04 Aug 2023 23:31:09 +0000
Message-ID: <247072.c1666272817@nixpkgs.nixlore.dev>
In-Reply-To: <247072@nixpkgs.nixlore.dev>
References: <247072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247072#issuecomment-1666272817
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build dolphin-emu

Fails for me on macos 10.15, but it's a `unable to execute command: posix_spawn failed: Argument list too long` error so could be system specific.
