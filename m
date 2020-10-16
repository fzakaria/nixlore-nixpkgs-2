From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Fri, 16 Oct 2020 12:52:05 +0000
Message-ID: <98611.c710026234@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-710026234
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is parsing the entire WORKSPACE file, so it is indeed a superset. It could probably just read additional_distfiles from bazel, but I'm not interested in pursuing this further.
> [](#)

I’m sorry, I still don’t understand what you mean. What exactly is the problem here?
