From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Mon, 25 Jul 2022 18:41:28 +0000
Message-ID: <181478.c1194467287@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#issuecomment-1194467287
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does having these settings in both the `http` and a `server` block interact? Do they get overwritten? Appended?
