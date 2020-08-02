From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: fix https redirect
Date: Sun, 02 Aug 2020 13:38:34 +0000
Message-ID: <94551.r459649493@nixpkgs.nixlore.dev>
In-Reply-To: <94551@nixpkgs.nixlore.dev>
References: <94551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94551#pullrequestreview-459649493
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What do you do for dns? For our internal sites I use dns challenge with let's encrypt to provision ssl certificates and it's dead simple. I would highly recommend this over the alternative (though I still approve this PR :+1:).

Also I'm a huge fan of your avatar :smile:
