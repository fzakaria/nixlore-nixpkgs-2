From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sun, 30 Jan 2022 08:34:05 +0000
Message-ID: <147559.c1025095726@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#issuecomment-1025095726
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit, yes, nothing change for that: each entry in `commands` generates a `systemd` service running a `syncoid`.
