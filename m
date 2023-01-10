From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm: version bump via lisp-modules-new
Date: Tue, 10 Jan 2023 23:07:10 +0000
Message-ID: <209405.c1378011847@nixpkgs.nixlore.dev>
In-Reply-To: <209405@nixpkgs.nixlore.dev>
References: <209405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209405#issuecomment-1378011847
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `lispPackages_new.sbclWithPackages (p: [p.stumpwm])` ? Now, I am not sure it does anything useful either.
