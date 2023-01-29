From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Sun, 29 Jan 2023 13:26:12 +0000
Message-ID: <213265.c1407663541@nixpkgs.nixlore.dev>
In-Reply-To: <213265@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#issuecomment-1407663541
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `buildNpmPackage` for the client now so I don't have to commit a 14k LOC file with the dependencies
