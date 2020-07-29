From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Wed, 29 Jul 2020 22:46:54 +0000
Message-ID: <94108.c665969135@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-665969135
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that diffoscope doesn't show any significant changes before and after this PR, so this is essentially just a code cleanup that can't break anything. But I say let's take this opportunity to verify the package still works and has all deps it needs.
