From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: default to 23.0.1
Date: Thu, 06 Apr 2023 07:42:58 +0000
Message-ID: <223238.c1498627868@nixpkgs.nixlore.dev>
In-Reply-To: <223238@nixpkgs.nixlore.dev>
References: <223238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223238#issuecomment-1498627868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, so I don't know... perhaps default darwin to `mesa_22_3_7` for now as we keep it anyway?

EDIT: I mean, who knows how 23 would work on darwin?  Upstream it won't even build and Homebrew haven't merged it yet.
