From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Tue, 03 Oct 2023 09:01:56 +0000
Message-ID: <255802.c1744539149@nixpkgs.nixlore.dev>
In-Reply-To: <255802@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#issuecomment-1744539149
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess this can be merged, but we should be cleaning up the derivation instead and make electron inherently overridable as we seem to keep changing it.
