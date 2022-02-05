From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] gocyclo: 2015-02-08 -> 0.4.0
Date: Sat, 05 Feb 2022 13:40:21 +0000
Message-ID: <158009.c1030627410@nixpkgs.nixlore.dev>
In-Reply-To: <158009@nixpkgs.nixlore.dev>
References: <158009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158009#issuecomment-1030627410
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![grafik](https://user-images.githubusercontent.com/7512804/152644309-34e32547-2d1b-4376-9dec-af9c42c35f47.png)

Okay there is nothing changed according to the "old" cli-interface.

But the calculaton is different 🤔 
![grafik](https://user-images.githubusercontent.com/7512804/152644420-56109011-0720-4613-ae6d-6198e5d4353a.png)

But the output-format is the same, so script that uses gocyclo will not break. So its okay for me 👍
