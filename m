From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud25Packages.apps.recognize: init at 3.3.6
Date: Thu, 06 Jul 2023 13:11:35 +0000
Message-ID: <211631.c1623656082@nixpkgs.nixlore.dev>
In-Reply-To: <211631@nixpkgs.nixlore.dev>
References: <211631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1623656082
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, did you do something to tell `recognize` the correct node path, because for me it still does not work even after recompiling using `npm ci` and I have the feeling it might be due to still trying to use some other node executable (mind though I have no idea about node development...).
