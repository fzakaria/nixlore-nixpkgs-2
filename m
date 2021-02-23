From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 15:44:47 +0000
Message-ID: <114024.c784295971@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-784295971
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the latest Proton all my games first start with the wrong size

I had a similar problem, though less pervasive. I have an ultrawide monitor, and games that weren't previously configured to run on its resolution (mostly the ones I hadn't played yet) would start on regular 1080p, and Steam would lower my desktop resolution to match. After changing the settings in game, though, it went away. Have you tried that? Do the settings reset on relaunching the game or anything weird like that?
