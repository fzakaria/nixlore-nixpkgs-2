From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codec2: 1.0.1 -> 1.0.3
Date: Tue, 28 Dec 2021 23:11:44 +0000
Message-ID: <152516.c1002316662@nixpkgs.nixlore.dev>
In-Reply-To: <152516@nixpkgs.nixlore.dev>
References: <152516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152516#issuecomment-1002316662
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure in `sdrangel-6.17.2` appears to be unrelated to codec2 update: [c8jcccw5v694wskgk631h7n0i5rb6pcr-sdrangel-6.17.2.log](https://github.com/NixOS/nixpkgs/files/7786660/c8jcccw5v694wskgk631h7n0i5rb6pcr-sdrangel-6.17.2.log)

Might be due to a change in the Boost interface.
