From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 14:30:04 +0000
Message-ID: <148543.c986036909@nixpkgs.nixlore.dev>
In-Reply-To: <148543@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#issuecomment-986036909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One usual complication with upstream systemd units is support for CentOS 7. (old systemd, many features still missing)

Systemd just ignores unknown hardenings so this should be not an issue.
