From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at version 0.1.21
Date: Tue, 04 Apr 2023 20:43:56 +0000
Message-ID: <221090.c1496581992@nixpkgs.nixlore.dev>
In-Reply-To: <221090@nixpkgs.nixlore.dev>
References: <221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221090#issuecomment-1496581992
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you make a PR against master, it will automatically reach the `unstable` channel after usually about a day, sometimes longer. It's already in the `unstable` channel: https://nixpk.gs/pr-tracker.html?pr=221090 and you can use it from there.
If you want this to be in the 22.11 release, you need to backport this PR, read the https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md document for that.
