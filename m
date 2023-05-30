From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breitbandmessung: 3.1.0 -> 3.3.0
Date: Tue, 30 May 2023 11:50:02 +0000
Message-ID: <234972.c1568296711@nixpkgs.nixlore.dev>
In-Reply-To: <234972@nixpkgs.nixlore.dev>
References: <234972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234972#issuecomment-1568296711
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#233841 does the update as well and fixes the Electron version.

Also, this PR doesn't update the `x86_64-darwin` source hash, which would break the build.
