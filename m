From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Sat, 06 Aug 2022 00:39:12 +0000
Message-ID: <185090.c1207107006@nixpkgs.nixlore.dev>
In-Reply-To: <185090@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#issuecomment-1207107006
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt ah, thank you for these suggestions! it seemed like the tests were getting run automatically when i built this locally, but i wasn't sure if it was the right thing to do. having a `checkPhase` is much nicer.
