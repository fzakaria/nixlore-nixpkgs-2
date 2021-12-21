From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_cspnonce: init at 1.3
Date: Tue, 21 Dec 2021 17:21:10 +0000
Message-ID: <93527.r837689005@nixpkgs.nixlore.dev>
In-Reply-To: <93527@nixpkgs.nixlore.dev>
References: <93527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93527#pullrequestreview-837689005
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Luvely & builds (though at some point we ought to fix the random generation in the original module - as it is not cryptographically secure). Added an issue https://github.com/wyday/mod_cspnonce/issues/8 and a potential fix https://github.com/wyday/mod_cspnonce/pull/9

Reviewed-by: dirkx <dirkx@users.noreply.github.com>
