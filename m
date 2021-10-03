From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 13:32:29 +0000
Message-ID: <136909.r769587919@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#pullrequestreview-769587919
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second half looks ok. Some removed invalid defaults on a module without maintainer, that's about it.
My reviews of the code have been quick. I've looked for things that were unusual, but haven't checked every quotation mark and such. Those have low impact and can be fixed later if such mistakes remain. This PR fixes many more of those problems than it creates.
I'll build the docs now and probably merge after if that's ok.
