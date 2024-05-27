From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: broken webkit integration
Date: Mon, 27 May 2024 14:32:43 +0000
Message-ID: <227930.c2133606645@nixpkgs.nixlore.dev>
In-Reply-To: <227930@nixpkgs.nixlore.dev>
References: <227930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227930#issuecomment-2133606645
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also improvement on our front, it now shows "tls support is not available" in stead of straight crashing.

Edit: which can be fixed by adding glib-networking.
