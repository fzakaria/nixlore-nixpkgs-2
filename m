From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hub: Add test, git reference
Date: Sun, 03 Jan 2021 20:49:01 +0000
Message-ID: <107887.c753674137@nixpkgs.nixlore.dev>
In-Reply-To: <107887@nixpkgs.nixlore.dev>
References: <107887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107887#issuecomment-753674137
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of that is needed with `installCheckPhase` as it's run as part of the build process.
