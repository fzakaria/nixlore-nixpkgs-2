From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] KDE Frameworks 5.80 and Applications 20.12.3
Date: Mon, 29 Mar 2021 23:28:55 +0000
Message-ID: <117947.c809792074@nixpkgs.nixlore.dev>
In-Reply-To: <117947@nixpkgs.nixlore.dev>
References: <117947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117947#issuecomment-809792074
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:

1. how about tagging the minimum required Qt version on a frameworks/plasma release level instead of having to tag the individual packages? I doubt a lot of people are building only the parts of KDE frameworks that happen to work with an older version of Qt. 

2. I've gone ahead and made a KDE team with everyone interested. Makes it easier to ping people with what's going on.
