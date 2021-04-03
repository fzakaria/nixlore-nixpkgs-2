From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] gogs: 0.11.91 -> 0.12.3
Date: Sat, 03 Apr 2021 12:35:42 +0000
Message-ID: <118390.c812859684@nixpkgs.nixlore.dev>
In-Reply-To: <118390@nixpkgs.nixlore.dev>
References: <118390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118390#issuecomment-812859684
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted the change for now, but master still has the same problem.  If somebody upgrades from 20.09 to master (or 21.05), they'll have a broken gogs setup.
