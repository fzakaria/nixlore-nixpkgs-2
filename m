From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: update patches
Date: Thu, 18 Nov 2021 05:52:12 +0000
Message-ID: <146463.c972560202@nixpkgs.nixlore.dev>
In-Reply-To: <146463@nixpkgs.nixlore.dev>
References: <146463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146463#issuecomment-972560202
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test failure is as follow:
error: unable to download 'https://ftpmirror.gnu.org/bash/bash-5.1-patches/bash51-012': HTTP error 404

I can confirm I have the same error, ftpmirror around the world are probably just not updated yet? it finds up to 008 just fine.
