From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimPackages.zippy: 0.7.3 -> 0.9.9
Date: Sun, 05 Jun 2022 07:54:38 +0000
Message-ID: <176342.c1146759346@nixpkgs.nixlore.dev>
In-Reply-To: <176342@nixpkgs.nixlore.dev>
References: <176342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176342#issuecomment-1146759346
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/guzba/zippy/commit/8c431841f3130ac3705d12cd90e18d5e2ffcf26e#diff-b0b12455b57f6771854b714d05f40560590a4a70f6e4a92ff8d8bd62db7b9d77R5 is problematic as the test_ziparchives no longer extracts to a temporary directory.
