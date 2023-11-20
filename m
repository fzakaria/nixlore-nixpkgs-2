From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 20 Nov 2023 12:09:08 +0000
Message-ID: <248972.c1818946574@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1818946574
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to the above, I'm not sure if hwmon or liquidctl support your fans. From some light googling, you might need specialised software:

- https://community.frame.work/t/linux-fan-speed-controller-with-custom-speed-curve/17208
  - https://github.com/TamtamHero/fw-fanctrl
- https://www.howett.net/posts/2021-12-framework-ec
  - https://github.com/DHowett/framework-ec
