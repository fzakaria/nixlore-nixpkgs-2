From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: drop darwin support
Date: Tue, 26 Jul 2022 11:55:52 +0000
Message-ID: <182714.c1195386467@nixpkgs.nixlore.dev>
In-Reply-To: <182714@nixpkgs.nixlore.dev>
References: <182714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182714#issuecomment-1195386467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why it's marked with so many rebuilds.  If that's a mistake, perhaps target at `staging-next`, as the kmod update is in there already?  (PR #182386)
