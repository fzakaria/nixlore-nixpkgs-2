From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Civ6 on Steam
Date: Fri, 11 Jun 2021 19:42:18 +0000
Message-ID: <126389.c859800669@nixpkgs.nixlore.dev>
In-Reply-To: <126389@nixpkgs.nixlore.dev>
References: <126389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126389#issuecomment-859800669
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I learnt that while the Civilisation VI launcher does not start on Linux, it can be bypassed by opening the `Civ6` file and changing

    ./GameGuide/Civ6

to

    ./Civ6Sub
