From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.4.0 -> 0.5.0
Date: Mon, 25 Oct 2021 10:21:22 +0000
Message-ID: <142843.c950767197@nixpkgs.nixlore.dev>
In-Reply-To: <142843@nixpkgs.nixlore.dev>
References: <142843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142843#issuecomment-950767197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this would be a too large rebuild due to systemd depending on it, but apparently this dependency is disabled by default.
