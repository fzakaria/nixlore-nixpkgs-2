From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: Fix udev rules installation
Date: Thu, 28 Sep 2023 03:14:52 +0000
Message-ID: <130551.c1738375181@nixpkgs.nixlore.dev>
In-Reply-To: <130551@nixpkgs.nixlore.dev>
References: <130551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130551#issuecomment-1738375181
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add the package to `services.udev.packages`
