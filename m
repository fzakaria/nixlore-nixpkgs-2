From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Documentation: Add UML diagrams
Date: Wed, 05 Oct 2022 06:43:47 +0000
Message-ID: <192058.c1268014812@nixpkgs.nixlore.dev>
In-Reply-To: <192058@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058#issuecomment-1268014812
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not really Nixpkgs specific

I agree on the principle that we should only maintain specific documentation. In this case, unless we can link to a generic description of the PR workflow that doesn't diverge from what we actually do here, this is a valuable addition. Otherwise it's not clear at all how the process works in detail until observing it a couple of times.

For instance, the bit with reminding maintainers is already crucial. I think this is a convention worth making explicit, as barely anyone on the outside can imagine what kind of a firehose Nixpkgs notifications can be - even if you're careful about what you subscribe to.
