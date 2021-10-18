From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet: add caddy reverse proxy option
Date: Mon, 18 Oct 2021 10:10:59 +0000
Message-ID: <140495.c945614932@nixpkgs.nixlore.dev>
In-Reply-To: <140495@nixpkgs.nixlore.dev>
References: <140495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140495#issuecomment-945614932
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally got this to work. Missing Host header (cussing the old me thinking it was an unimportant detail).
I'm going to merge this for now, but I'm happy to take feedback at a later date in case there is any.
