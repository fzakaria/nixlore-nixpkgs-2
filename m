From: "keks" <keks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.importCargoLock fails with git dependencies of the same package and version
Date: Mon, 31 Mar 2025 15:44:07 +0000
Message-ID: <183344.c2766639742@nixpkgs.nixlore.dev>
In-Reply-To: <183344@nixpkgs.nixlore.dev>
References: <183344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183344#issuecomment-2766639742
X-GitHub-Login: keks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error even though my Cargo.lock contains the offending package (a git dep) only once. Is that the same issue or should I file a new one?
