From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Sat, 25 Jul 2020 18:29:01 +0000
Message-ID: <93619.c663886346@nixpkgs.nixlore.dev>
In-Reply-To: <93619@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#issuecomment-663886346
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's a good point, I only started using the tool myself a few weeks ago, but I have it installed via `nix-shell` for the projects and use it mostly for development. I could definitely see someone having it installed in their profile side by side task warrior. It would probably be best to rename the binary, I will see if I can't get that sorted

Looks great now! I have pushed one more small change (a way of handling the version that is more canonical in `nixpkgs`). I'll merge the PR when ofborg is happy.
