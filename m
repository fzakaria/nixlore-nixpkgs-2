From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Thu, 09 Feb 2023 08:38:08 +0000
Message-ID: <206614.c1423820480@nixpkgs.nixlore.dev>
In-Reply-To: <206614@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#issuecomment-1423820480
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already updated MuseScore in #206559. You may need to wait for the next NixOS release or switch to the unstable channel to get it.
As to Muse Hub, you can file a [packaging request here](https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=0.kind%3A+packaging+request&template=packaging_request.md&title=Package+request%3A+PACKAGENAME). It’s however difficult to package because it’s only distributed as a .deb package last I checked.
