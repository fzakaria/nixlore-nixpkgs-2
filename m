From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: increase systemd device timeout
Date: Mon, 29 May 2023 20:32:38 +0000
Message-ID: <219106.r1449844458@nixpkgs.nixlore.dev>
In-Reply-To: <219106@nixpkgs.nixlore.dev>
References: <219106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219106#pullrequestreview-1449844458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do this smarter other than worst case waiting 5 Minutes? What is the default? If it is 90 sec could we just increase it to 180?
