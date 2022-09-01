From: "hall" <hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.17 -> 0.21
Date: Thu, 01 Sep 2022 16:39:52 +0000
Message-ID: <183907.c1234524873@nixpkgs.nixlore.dev>
In-Reply-To: <183907@nixpkgs.nixlore.dev>
References: <183907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183907#issuecomment-1234524873
X-GitHub-Login: hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely familiar with the testing process but just wanted to add that when I switch to `inputs.nixpkgs.url = github:tomfitzhenry/nixpkgs/phoc-0.20;` [my config](https://gitlab.com/hall/hall/-/blob/6749c426a2f3108a309e658b1f5f4f05532373b1/hosts/linux/aarch64/pinephone/configuration.nix) (for comparison) boots fine with the updated packages (thanks @tomfitzhenry :100: ).

Also, just saw a notification that [phosh v0.21.0](https://gitlab.gnome.org/World/Phosh/phosh/-/releases/v0.21.0) was released.
