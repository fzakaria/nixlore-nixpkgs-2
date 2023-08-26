From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.typst-mode: replace program
Date: Sat, 26 Aug 2023 12:09:01 +0000
Message-ID: <251201.c1694327344@nixpkgs.nixlore.dev>
In-Reply-To: <251201@nixpkgs.nixlore.dev>
References: <251201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251201#issuecomment-1694327344
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg eval only reports a warning because of the missing `meta.mainProgram` in typst itself. I can fix that there as well if you want.
