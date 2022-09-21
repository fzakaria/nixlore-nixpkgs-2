From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 15:50:20 +0000
Message-ID: <192249.c1253899778@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1253899778
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an old discussion about higher memory consumption and OOM errors [here](https://github.com/paperless-ngx/paperless-ngx/issues/768). It's probably not easy to debug. I haven't noticed it, either.

Does it occur with every document? Or does it correlate with its size and/or amount of text?
