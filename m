From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Mon, 25 Oct 2021 15:22:13 +0000
Message-ID: <140701.c951038785@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-951038785
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible that an empty hash doesnt produce `error: fetchYarnDeps requires a hash` but instead produces a hash mismatch like many other fetchers?
