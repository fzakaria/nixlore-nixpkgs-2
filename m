From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Tue, 13 Jun 2023 19:20:33 +0000
Message-ID: <236381.c1589889728@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1589889728
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did get the OpenSSL issue on an older version of 2021, but it disappeared after upgrading to 2022. A newer version of 2021 might also fix the issue. 

Kinda a long shot but maybe overriding extraLibs instead of extraPkgs would do something different?
