From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] gnome-decoder: fixup build after pipewire updates
Date: Tue, 28 Feb 2023 10:09:38 +0000
Message-ID: <218775.c1447906501@nixpkgs.nixlore.dev>
In-Reply-To: <218775@nixpkgs.nixlore.dev>
References: <218775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218775#issuecomment-1447906501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the fix won't work until `staging-next-22.11`, most likely due to the further pipewire update including a fix around those macros.
