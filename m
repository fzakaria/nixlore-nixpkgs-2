From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 06 Oct 2023 22:03:44 +0000
Message-ID: <259040.c1751448897@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1751448897
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing blocking really but I want to get into 23.11 
- a refacto to make neovim configuration  more discoverable (no breaking change, just leveraging structured attributes)
- an update of the lua package set that has been blocked by various broken packages on luarocks.org. I've been working towards fixing those for the past few months and the situation has recently been unblocked so I should be able to bump the set next week. 

NB: I added those to the board
