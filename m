From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sat, 05 Nov 2022 13:12:40 +0000
Message-ID: <199294.c1304544606@nixpkgs.nixlore.dev>
In-Reply-To: <199294@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#issuecomment-1304544606
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged the binary for now because the source requires quite a few dependencies currently unavailable. I started packaging them, but ran into troube with some, mainly PySide6, which also required more unavailable dependencies.

I thought it may be worth packaging the binary to get it working for now, and then spend more time trying to get the source packaged.
