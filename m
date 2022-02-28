From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: always bind on localhost by default
Date: Mon, 28 Feb 2022 15:04:23 +0000
Message-ID: <162214.r895199799@nixpkgs.nixlore.dev>
In-Reply-To: <162214@nixpkgs.nixlore.dev>
References: <162214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162214#pullrequestreview-895199799
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@ncfavier thanks for spotting this, I'm appalled by what I've done, I'm only using Unix sockets so I've not taken care enough of the TCP :'(

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
