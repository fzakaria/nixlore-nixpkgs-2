From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Mon, 24 Apr 2023 13:34:03 +0000
Message-ID: <227301.c1520172833@nixpkgs.nixlore.dev>
In-Reply-To: <227301@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#issuecomment-1520172833
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And 32bit isn't supported by Qt6 any more...

> The issue with qt6 is that the applications look like crap under KDE because the theme isn't picked up automatically.
> https://github.com/NixOS/nixpkgs/pull/202103#issuecomment-1321389563

Yes, I feared as much.
In KDE Neon I had no UI issues with the Qt6 version of QOwnNotes.
