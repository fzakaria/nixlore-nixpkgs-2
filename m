From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Tue, 04 May 2021 13:40:10 +0000
Message-ID: <120549.c831950120@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-831950120
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the x64 EFI bootloader fails to build with the same error as the 32-bit one. :(
They did work on 8.0, so I'm not really sure what to do here.  How much do we want these bootloaders, I suppose?
