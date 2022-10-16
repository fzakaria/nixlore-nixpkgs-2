From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-oauth: init at 0.4.1
Date: Sun, 16 Oct 2022 19:36:29 +0000
Message-ID: <196309.c1280039267@nixpkgs.nixlore.dev>
In-Reply-To: <196309@nixpkgs.nixlore.dev>
References: <196309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196309#issuecomment-1280039267
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a dependency for it, though, regardless. It seems that they originally used it for a nokia subfolder, which is now missing. This does indeed mean that the Withings API actual code makes no use of the library.
