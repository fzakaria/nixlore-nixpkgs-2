From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 28 Sep 2021 18:26:18 +0000
Message-ID: <97362.c929514430@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-929514430
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downside of this is that you need to know the mac address, a larger burden for the user who wants to enable it.
I tried using the name attribute as described in the arch wiki article, but it did not work.
