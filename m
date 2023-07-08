From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.canals: init at 0.2.2
Date: Sat, 08 Jul 2023 16:59:10 +0000
Message-ID: <242175.c1627423770@nixpkgs.nixlore.dev>
In-Reply-To: <242175@nixpkgs.nixlore.dev>
References: <242175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242175#issuecomment-1627423770
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mind not using `rec`. I personally don't like it because it doesn't make variable origin apparent.

I don't mind at all!

I didn't realize the tests need the Internet (I still need to turn on the sandbox on my aarch64-darwin machine somehow). Let me take a look.
