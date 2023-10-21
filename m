From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Sat, 21 Oct 2023 13:35:14 +0000
Message-ID: <231483.c1773794096@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#issuecomment-1773794096
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. I needed to update the Dart fixup hook to work better with the recently added use of wrapGAppsHook in Flutter, but everything else is pretty much the same.
