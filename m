From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] awscli: 1.19.97 -> 1.20.25
Date: Mon, 13 Sep 2021 19:21:45 +0000
Message-ID: <134862.c918503730@nixpkgs.nixlore.dev>
In-Reply-To: <134862@nixpkgs.nixlore.dev>
References: <134862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134862#issuecomment-918503730
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this makes sense now. I froze all the dependencies `nixops` has, so they are compatible with Python 2.
