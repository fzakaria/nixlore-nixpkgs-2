From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 12:02:06 +0000
Message-ID: <221547.c1477716227@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1477716227
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that 10.13 is now 5+ years old and that SDK bump has ended up being a lot harder than anyone anticipated, I'm wondering if maybe it's time for QEMU to adopt the impure 11.0 sdk. The list of things that this derivation is having to patch out seems like it's growing.

I don't know enough about the Darwin situation to make the call, so since we have a rebased patch now, I'll leave that to somebody else to propose in a different PR if it's the right thing to do.
