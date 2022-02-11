From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiatracker: init at 1.3
Date: Fri, 11 Feb 2022 13:12:15 +0000
Message-ID: <158645.c1036200327@nixpkgs.nixlore.dev>
In-Reply-To: <158645@nixpkgs.nixlore.dev>
References: <158645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158645#issuecomment-1036200327
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed all the Darwin stuff in https://github.com/fgaz/nixpkgs/pull/3, builds & works on my machine now.

> Do you think we should package that instead, or do both?

I would be in favour of doing both just cuz "why not?". But I don't have much experience with using trackers or the TIA so I can't judge how crucial these changes are (except undo/redo, which is obviously an improvement).
