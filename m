From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Wed, 12 Jun 2024 01:16:36 +0000
Message-ID: <212328.c2161879206@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-2161879206
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested by @FlafyDev, the engine is now opt-in as the source code is 21GB to fetch (and Flutter's tool requires the source code to be available to use the engine) and a single engine build can be around 4GB to 7GB.
