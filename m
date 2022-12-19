From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.nemo-with-extensions: init
Date: Mon, 19 Dec 2022 15:08:18 +0000
Message-ID: <206847.c1357809175@nixpkgs.nixlore.dev>
In-Reply-To: <206847@nixpkgs.nixlore.dev>
References: <206847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206847#issuecomment-1357809175
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Override the `nemo-with-extensions` package to add/remove some extensions. Extensions can also be disabled in the settings:

https://user-images.githubusercontent.com/20080233/208465933-54b4a958-ac07-498c-924d-203aefc6b53e.png

It is now possible to change folder colors:

https://user-images.githubusercontent.com/20080233/208456515-ac6a9b2d-5a7c-4561-84ca-da46a877a3b2.png

@ofborg test cinnamon
