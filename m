From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {sublime4,sublime-merge}: fix updateScript and update dev packages
Date: Wed, 17 Aug 2022 11:52:58 +0000
Message-ID: <186925.r1075585192@nixpkgs.nixlore.dev>
In-Reply-To: <186925@nixpkgs.nixlore.dev>
References: <186925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186925#pullrequestreview-1075585192
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've reverted your bumps commits and tested (on an x86-64 linux):
```

Going to be running update for following packages:
 - sublimetext4-4125

Press Enter key to continue...

Running update for:
 - sublimetext4-4125: UPDATING ...
 - sublimetext4-4125: DONE.

Packages updated!
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
