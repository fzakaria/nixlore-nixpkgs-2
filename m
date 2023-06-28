From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskew: ensure libtiff can be found at runtime
Date: Wed, 28 Jun 2023 12:03:00 +0000
Message-ID: <199353.c1611277590@nixpkgs.nixlore.dev>
In-Reply-To: <199353@nixpkgs.nixlore.dev>
References: <199353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199353#issuecomment-1611277590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested deskew with this PR on a tiff image, and it didn't do much, but at least it didn't segfault of something.
