From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Sun, 13 Jun 2021 18:15:57 +0000
Message-ID: <126771.c860250578@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-860250578
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on a quick search I'd say that it's some kernel-level regression, e.g. https://gitlab.freedesktop.org/drm/amd/-/issues/1598 (but I've seen also recent posts elsewhere)
