From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Tue, 13 Oct 2020 16:41:52 +0000
Message-ID: <98611.c707868446@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-707868446
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not deep enough into the bazel build anymore to have much of an opinion on whether this change is correct, it is all very confusing and you never know if things have to be there because of a bug in bazel or a works-as-intended.

So I’d say let’s merge this and see what breaks.
