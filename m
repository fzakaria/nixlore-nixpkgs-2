From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Wed, 19 Jan 2022 12:52:50 +0000
Message-ID: <145767.c1016437188@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-1016437188
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr also changes the font format used from static one to variable fonts, and is causing strange rendering issues on my system. I'm not familiar with variable fonts, do we need some extra fontconfig rules to fully utilize them?
