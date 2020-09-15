From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipython: 7.17 -> 7.16.1 (downgrade on Python 3.6 for compatibility)
Date: Tue, 15 Sep 2020 07:01:18 +0000
Message-ID: <98024.c692510444@nixpkgs.nixlore.dev>
In-Reply-To: <98024@nixpkgs.nixlore.dev>
References: <98024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98024#issuecomment-692510444
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Should we also have IPython 7.9 for compatibility with Python 3.5? It looks like we never actually had IPython 7.9, since we jumped from 7.8 to 7.10 in 1f7ee3e040e1efd2e9803356b1c71f03c688afda.
