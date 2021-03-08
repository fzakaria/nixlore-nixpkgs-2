From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.53.2 -> 1.54.1
Date: Mon, 08 Mar 2021 17:54:36 +0000
Message-ID: <115249.c792950254@nixpkgs.nixlore.dev>
In-Reply-To: <115249@nixpkgs.nixlore.dev>
References: <115249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115249#issuecomment-792950254
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this release includes support for Apple ARM Silicon (the M1 platform). https://code.visualstudio.com/updates/v1_54#_apple-silicon
Maybe that should be added to the package/update script? I would consider doing it, but I don't have either an M1 or darwin system to test on.
