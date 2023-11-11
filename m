From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Sat, 11 Nov 2023 15:05:32 +0000
Message-ID: <249523.c1806839174@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1806839174
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this also fail with the `TypeError: Signal.__init__() got an unexpected keyword argument 'providing_args'` error? I don't know how useful this change is on it's own as long as either that issue is not fixed or it is updated to the (currently unreleased seafile 11)
