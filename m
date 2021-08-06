From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.5 -> 21.2.0
Date: Fri, 06 Aug 2021 22:16:16 +0000
Message-ID: <132914.c894545411@nixpkgs.nixlore.dev>
In-Reply-To: <132914@nixpkgs.nixlore.dev>
References: <132914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132914#issuecomment-894545411
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an expert in mesa, but considering that every `.0` release has a "this is a development release" notice, maybe it'd be better if we bumped to `21.1.6` until `21.2.1` becomes available, as suggested by upstream? While I'm keen to stay on latest for many things on my own systems, I don't love the idea of bumping everyone to a dev release :sweat_smile:

Relatedly, there's #130259 open
