From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 14 Sep 2022 21:00:00 +0000
Message-ID: <175000.c1247296398@nixpkgs.nixlore.dev>
In-Reply-To: <175000@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#issuecomment-1247296398
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes I adopted the most, but I would not restrict the packaging only for the official provided packages. Officially, is only Linux amd64/arm64 packaged. The difference is the packaged Java. 

As we use our own Java, we can support any platform our own java supports 😅
