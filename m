From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Tue, 10 May 2022 19:06:40 +0000
Message-ID: <95412.c1122761954@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-1122761954
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bump? What exactly is needed to have this merged?

Initially there were issues with loading the right module for gtk2 and gtk3 apps but since gtk2 has been deprecated I should take a moment to remove that from the package and then it should be ready to merge.
