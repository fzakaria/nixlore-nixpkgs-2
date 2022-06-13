From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Mon, 13 Jun 2022 05:11:52 +0000
Message-ID: <158793.r1003781726@nixpkgs.nixlore.dev>
In-Reply-To: <158793@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#pullrequestreview-1003781726
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall looks good. 

I tested with the changes below and it works for me.

I wish upstream didn't take a hard line about restricting config paths to /etc/keyd (https://github.com/rvaiya/keyd/pull/70); that is rather idiosyncratic. Ah well.

Let's get this merged!
