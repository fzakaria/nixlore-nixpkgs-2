From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk.sdk doesn't exist on aarch64
Date: Mon, 09 Aug 2021 04:20:25 +0000
Message-ID: <131791.c894940238@nixpkgs.nixlore.dev>
In-Reply-To: <131791@nixpkgs.nixlore.dev>
References: <131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131791#issuecomment-894940238
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of those commits seem to be related to a single package. You could make separate PRs for this and get those isolated changes merged pretty quickly.

For the more involved changes, it would be good if you could get a review from someone with a Aarch64 macos.
If you look into the nixpkgs commit done for Aarch64 and ask some of the people who did those, you should be able to get feedback.

Let me know if anything doesn't make sense.
