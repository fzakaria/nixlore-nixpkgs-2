From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: Adapt to BSD-common infra changes for FreeBSD
Date: Thu, 06 Oct 2022 15:55:38 +0000
Message-ID: <194698.r1133255860@nixpkgs.nixlore.dev>
In-Reply-To: <194698@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698#pullrequestreview-1133255860
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approach makes sense.

So `BSD_PATH` is the path of the component we're building? Can we call it something less confusing?
