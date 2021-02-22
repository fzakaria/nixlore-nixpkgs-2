From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: fix console setting reloading
Date: Mon, 22 Feb 2021 17:00:33 +0000
Message-ID: <113804.c783520459@nixpkgs.nixlore.dev>
In-Reply-To: <113804@nixpkgs.nixlore.dev>
References: <113804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113804#issuecomment-783520459
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, I tested that reloading doesn't break the desktop sessions with gdm (which used to be a problem in the past).
