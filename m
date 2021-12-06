From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Mon, 06 Dec 2021 15:05:28 +0000
Message-ID: <147506.c986860529@nixpkgs.nixlore.dev>
In-Reply-To: <147506@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#issuecomment-986860529
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this on Wednesday (2021-12-08) unless anyone objects. It would be nice to get some more eyes on the v8 change, but it shouldn't affect nodejs (unless it fails the build), since it doesn't touch any of the default outputs.
