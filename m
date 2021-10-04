From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Mon, 04 Oct 2021 22:31:53 +0000
Message-ID: <97362.c933905626@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-933905626
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably worth upstreaming my fork without the secure on support. I doubt anyone actually uses it (as shown by the fact that systend only had half assed support, but nobody complained). Waiting for the next systems release, if it even gets merged by then, is not really in my interest and the people having to manually setup wol due to it not working for them.
