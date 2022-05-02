From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-hakari: init at 0.9.13
Date: Mon, 02 May 2022 12:50:52 +0000
Message-ID: <170889.c1114810289@nixpkgs.nixlore.dev>
In-Reply-To: <170889@nixpkgs.nixlore.dev>
References: <170889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170889#issuecomment-1114810289
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it usually means that you make update MRs when they come and that you review updates of MR on the package itself. Also just verifying that the package works with related MRs (like when rust updates and the like). Following the releases and having the package installed is usually enough. If you care enough about the package to use it, it's 80% of the way there.
The problem with having an unmaintained package is that they usually don't work anymore at some point and it gives nixos a bad reputation for not working software.
