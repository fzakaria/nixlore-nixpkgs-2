From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 103: nss-3.53.1: 1 advisory [9.1]
Date: Sat, 31 Jul 2021 15:55:31 +0000
Message-ID: <128402.c890368017@nixpkgs.nixlore.dev>
In-Reply-To: <128402@nixpkgs.nixlore.dev>
References: <128402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128402#issuecomment-890368017
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a quick glance, this seems to be fixed in 3.53 branch upstream but there's no tag/release :-(  Main packages using 3.53 are the current `firefox-esr` and `thunderbird` (both synced on nixos-unstable and nixos-21.05).
