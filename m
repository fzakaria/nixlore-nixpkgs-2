From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] peertube: 4.3.1 -> 5.0.0
Date: Thu, 22 Dec 2022 04:49:28 +0000
Message-ID: <205955.c1362415634@nixpkgs.nixlore.dev>
In-Reply-To: <205955@nixpkgs.nixlore.dev>
References: <205955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205955#issuecomment-1362415634
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything left to do for this to be merged @Izorkin ?

There's nothing more to add at this point.

> How does migrations works in major versions of PeerTube? Is it just fine? Don't we need to introduce a stateVersion for this?

It seems that the migration is automatic.
All important notes are listed here - https://github.com/Chocobozzz/PeerTube/releases/tag/v5.0.0
