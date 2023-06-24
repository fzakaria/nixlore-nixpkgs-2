From: "Smtbook" <Smtbook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Sat, 24 Jun 2023 12:33:52 +0000
Message-ID: <239490.c1605454458@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-1605454458
X-GitHub-Login: Smtbook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me, `qemu-guest-agent.service` and `spice-vdagentd.service` both seemed to be running, but clipboard sharing and auto resizing were all unavailable.
