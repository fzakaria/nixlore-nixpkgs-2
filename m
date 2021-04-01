From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] belr: 4.4.34 -> 4.5.0
Date: Thu, 01 Apr 2021 17:25:10 +0000
Message-ID: <118244.r626492255@nixpkgs.nixlore.dev>
In-Reply-To: <118244@nixpkgs.nixlore.dev>
References: <118244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118244#pullrequestreview-626492255
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't merge this PR. It's better to update all the Linphone related packages at the same time because otherwise updating only some of them might break the rest. I can make another PR which updates them all at once.
