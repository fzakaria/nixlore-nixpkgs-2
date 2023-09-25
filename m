From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Soju: various refactors
Date: Mon, 25 Sep 2023 21:22:16 +0000
Message-ID: <256974.c1734481079@nixpkgs.nixlore.dev>
In-Reply-To: <256974@nixpkgs.nixlore.dev>
References: <256974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256974#issuecomment-1734481079
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope I could convince you. However, since you're probably the one who decides whether this gets merged, just write „we agree to disagree“, and I'll amend, sparing us the further discussion.

No, it's not a blocker, just a nitpick on my part :). Let's go with your vision here. Please remove the `unset subPackages` part in the checkPhase then as well.
