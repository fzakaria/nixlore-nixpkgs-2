From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Mon, 29 Aug 2022 09:11:04 +0000
Message-ID: <158554.c1229993935@nixpkgs.nixlore.dev>
In-Reply-To: <158554@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#issuecomment-1229993935
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also opened a pull request for xray:

https://github.com/NixOS/nixpkgs/pull/187987

if possible, maybe don't install the v2ray package automatically? I tested your package with xray and it works, but I have to make sure the correct binary is used, since both are supported
