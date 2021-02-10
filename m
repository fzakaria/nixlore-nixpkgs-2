From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 11:25:04 +0000
Message-ID: <112640.c776641744@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776641744
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the actual fuck?

It seems that the nextcloud process tries to run as a user `jonas` (which is a user I configured as normal user a few weeks ago).
Why is this happening and what can I do?
It seems that the nextcloud user somehow got overwritten? I am not sure why and how, though!
