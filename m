From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Tue, 26 Jul 2022 12:11:06 +0000
Message-ID: <139411.c1195401950@nixpkgs.nixlore.dev>
In-Reply-To: <139411@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#issuecomment-1195401950
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended to drop `buildInputs` and just inject the X libs into rpath.
