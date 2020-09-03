From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concourse-bin: init at 6.5.1
Date: Thu, 03 Sep 2020 20:29:40 +0000
Message-ID: <96637.c686745958@nixpkgs.nixlore.dev>
In-Reply-To: <96637@nixpkgs.nixlore.dev>
References: <96637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96637#issuecomment-686745958
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary package contains more than just the `concourse` binary. Other things like `gdn` for that release are not trivial runnable on nixos but are required by the worker.
