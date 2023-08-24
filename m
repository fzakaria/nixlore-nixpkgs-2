From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etesync-dav: pull patch into flask to work with setuptools 67.5.0+
Date: Thu, 24 Aug 2023 00:51:51 +0000
Message-ID: <249847.c1690827125@nixpkgs.nixlore.dev>
In-Reply-To: <249847@nixpkgs.nixlore.dev>
References: <249847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249847#issuecomment-1690827125
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think unpinning `flask` is a good idea, and I am going to see if that's possible. In the meantime, I think it's best to merge this into staging-next so that the build doesn't break for users.
