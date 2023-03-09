From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: 2.7.18.6 -> 3.10.10
Date: Thu, 09 Mar 2023 12:13:08 +0000
Message-ID: <220329.c1461928063@nixpkgs.nixlore.dev>
In-Reply-To: <220329@nixpkgs.nixlore.dev>
References: <220329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220329#issuecomment-1461928063
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The more I think about it, the more I'm leaning towards removing the alias. Yes, it's a tiny bit more friction for new users, but it also prevents a lot of potential headaches.

Not opposed to removing it per se, but can you elaborate on the headaches you see? Maybe the question is whether we can expect users to read release notes if their python pkgs are changed during an upgrade to the next stable release?
