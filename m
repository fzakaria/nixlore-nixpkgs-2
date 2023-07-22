From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Sat, 22 Jul 2023 03:42:24 +0000
Message-ID: <231118.c1646445142@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1646445142
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's somewhat strange. Their own CI uses torch 2.0.1 on python 3.10 on Ubuntu and passes that test perfectly. Link [here](https://github.com/jmschrei/pomegranate/actions/runs/5048871600/job/13667912724). I think the bug might be something else.
