From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: disable fortify3 hardening flag
Date: Sun, 30 Jul 2023 05:36:20 +0000
Message-ID: <246134.c1657048162@nixpkgs.nixlore.dev>
In-Reply-To: <246134@nixpkgs.nixlore.dev>
References: <246134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246134#issuecomment-1657048162
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, the _whole_ point of this hardening is to cause (safe) crashes.

fair enough, I will have a closer look at crash.

makes me wonder what it writes to the tar if it doesn't crash !
