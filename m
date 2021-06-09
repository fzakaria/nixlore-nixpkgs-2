From: "ctrlcctrlv" <ctrlcctrlv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: mark as insecure
Date: Wed, 09 Jun 2021 14:11:08 +0000
Message-ID: <111579.c857728449@nixpkgs.nixlore.dev>
In-Reply-To: <111579@nixpkgs.nixlore.dev>
References: <111579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111579#issuecomment-857728449
X-GitHub-Login: ctrlcctrlv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to roll this back?

I'm libsixel's *de facto* maintainer now.

I fixed one CVE, libsixel/libsixel#8.
I think the other one is invalid, see https://github.com/saitoha/libsixel/issues/134#issuecomment-857726044.

I suppose you'll want a release? What else? You'll have to start pointing to the new repository too I imagine.
