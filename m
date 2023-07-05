From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stage-1: Log to secondary consoles
Date: Wed, 05 Jul 2023 02:15:59 +0000
Message-ID: <123039.c1620921710@nixpkgs.nixlore.dev>
In-Reply-To: <123039@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039#issuecomment-1620921710
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of systemd's stage-1 infra, which I assume intrinsically supports console multiplexing just like its stage-2 does.

I won't get back to dealing with the complexity of this.
