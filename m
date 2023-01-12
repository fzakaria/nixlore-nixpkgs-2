From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Thu, 12 Jan 2023 06:39:41 +0000
Message-ID: <209055.c1379878964@nixpkgs.nixlore.dev>
In-Reply-To: <209055@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#issuecomment-1379878964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we really need to nuke the references?

> Yes, we have to do it: `libgcc_s.so.1`

You're right.  I was wrong about this; I get it now.

Could you please mark [this](https://github.com/NixOS/nixpkgs/pull/209055#pullrequestreview-1240256395) resolved?
