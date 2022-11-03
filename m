From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] nextcloud25: init (non-breaking)
Date: Thu, 03 Nov 2022 08:25:49 +0000
Message-ID: <197514.c1301775522@nixpkgs.nixlore.dev>
In-Reply-To: <197514@nixpkgs.nixlore.dev>
References: <197514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197514#issuecomment-1301775522
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @dschrempf the warning is incorrect, it says to update to Nextcloud 25 but using the package pkgs.nextcloud24 doesn't make sense.
