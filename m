From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: set build timeout at eight hours
Date: Sat, 07 Nov 2020 10:52:36 +0000
Message-ID: <102138.c723430495@nixpkgs.nixlore.dev>
In-Reply-To: <102138@nixpkgs.nixlore.dev>
References: <102138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102138#issuecomment-723430495
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is blocking unstable

No, ATM it won't build at all (for a different reason).

EDIT: most likely it's rustc update.  I'm looking into it &ndash; and also there's thunderbird update among PRs.
