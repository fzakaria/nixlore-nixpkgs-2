From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 5.15.99 freezes at i915 module loading, breaks boot
Date: Mon, 13 Mar 2023 23:30:53 +0000
Message-ID: <220914.c1467118753@nixpkgs.nixlore.dev>
In-Reply-To: <220914@nixpkgs.nixlore.dev>
References: <220914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220914#issuecomment-1467118753
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that Linux 5.15.102 also still fixes the issue.
Given that 5.15.101, which supposedly also fixes this, is already in the nixos-22.11-small channel, I guess we can close this.
