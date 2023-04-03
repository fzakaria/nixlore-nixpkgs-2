From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 03 Apr 2023 11:11:46 +0000
Message-ID: <174634.c1494130220@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1494130220
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


From what I see, lispPackages are not owned by any subsystem team, making them hard to maintain them for this type of change.

Excluding those, the remaining packages can be fixed or are small enough to make this PR acceptable.

> > Is there anything holding this PR to go through?
> 
> I'd love for someone to merge #215561 before merging this! :)

If you cannot get someone to review it, don't hesitate to post it in NixOS Dev matrix or on the Discourse forum in the "PR ready for review".
