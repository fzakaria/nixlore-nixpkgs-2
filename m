From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: add withIasl option
Date: Wed, 01 Feb 2023 06:17:10 +0000
Message-ID: <213825.c1411524188@nixpkgs.nixlore.dev>
In-Reply-To: <213825@nixpkgs.nixlore.dev>
References: <213825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213825#issuecomment-1411524188
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the build commands to buildPhase for a specific reason. I remember there was an issue if I used prePhase or postPhase. Let me recheck.
