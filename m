From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Tue, 11 Jan 2022 16:22:10 +0000
Message-ID: <153803.c1010129828@nixpkgs.nixlore.dev>
In-Reply-To: <153803@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#issuecomment-1010129828
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol do the tests on Dura source code rely on Internet access? 

Nix do not allow internet connections, and therefore such tests, if exist, should be disabled.
