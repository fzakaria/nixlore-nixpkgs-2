From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: fix dependencies
Date: Sun, 07 Mar 2021 20:14:55 +0000
Message-ID: <115354.c792344567@nixpkgs.nixlore.dev>
In-Reply-To: <115354@nixpkgs.nixlore.dev>
References: <115354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115354#issuecomment-792344567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have locally run ``git rebase --onto=upstream/staging --onto=upstream/master HEAD~2`` to prevent a ping to many people but somehow it still happened.

> chardet update likely breaks things

Which packages would be most likely affected? I could split out the version if required.
