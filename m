From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add commandLineArgs
Date: Wed, 12 Mar 2025 17:40:00 +0000
Message-ID: <187764.c2718641272@nixpkgs.nixlore.dev>
In-Reply-To: <187764@nixpkgs.nixlore.dev>
References: <187764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187764#issuecomment-2718641272
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SamLukeYes why was `escapeShellArg` chosen over `escapeShellArgs`? It just makes it harder to pass multiple arguments imo
