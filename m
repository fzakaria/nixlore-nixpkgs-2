From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 03 Jan 2021 17:57:40 +0000
Message-ID: <107238.c753653593@nixpkgs.nixlore.dev>
In-Reply-To: <107238@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#issuecomment-753653593
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK if no one says anything son, I think i want to merge it because this rots decently.

 - I did @matthewbauer's change for GCC, though I have some misgivings.
 - The `isStatic` changes are technically orthogonal, so we can always do them after.
