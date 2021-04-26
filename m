From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Mon, 26 Apr 2021 02:06:06 +0000
Message-ID: <110454.c826453313@nixpkgs.nixlore.dev>
In-Reply-To: <110454@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#issuecomment-826453313
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added a `meta.platforms` entry, set to unix as the commit i'm using supposedly adds macos support (though that's just a build change that shouldn't affect us, it should mean it works)
