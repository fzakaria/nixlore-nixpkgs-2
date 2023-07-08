From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sat, 08 Jul 2023 06:51:19 +0000
Message-ID: <238323.c1626889165@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1626889165
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks sensible to me. Does postLinkSignHook still need to be passed down after https://github.com/NixOS/nixpkgs/pull/240433?
