From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Wed, 07 Jul 2021 21:28:18 +0000
Message-ID: <119110.r701462393@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#pullrequestreview-701462393
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With either the ffmpeg patch applied directly https://github.com/mohe2015/nixpkgs/commit/a7c88f13b97a528842e0d24127d7a16d139ef654 or on the whole nixpkgs I approve this.

I reviewed the code and tested all the options in the past. I checked that uploading and watching videos and commenting works just now with the above mentioned ffmpeg patch. I didn't test federation again though but tested it in the past with mastodon.

Reviewed-by: mohe2015 <mohe2015@users.noreply.github.com>
