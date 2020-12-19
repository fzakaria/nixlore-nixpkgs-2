From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcodegen: init at 1.6.0
Date: Sat, 19 Dec 2020 16:52:53 +0000
Message-ID: <107199.r555954228@nixpkgs.nixlore.dev>
In-Reply-To: <107199@nixpkgs.nixlore.dev>
References: <107199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107199#pullrequestreview-555954228
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK

It would be great if it was possible to rework the package later to build and package the shared library (`.so`) instead of a static object (`.a`) plus add the pkgconfig file.

Reviewed-by: prusnak <prusnak@users.noreply.github.com>
