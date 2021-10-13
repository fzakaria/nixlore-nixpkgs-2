From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Wed, 13 Oct 2021 00:32:06 +0000
Message-ID: <140902.c941797756@nixpkgs.nixlore.dev>
In-Reply-To: <140902@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#issuecomment-941797756
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I just noticed that I've added gcc9Stdenv to the patch which adds J-Link support. Fixed now.
