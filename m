From: "jaymehta-g" <jaymehta-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sublime4 failed to build , caused by openssl_1_1 being marked insecure
Date: Fri, 20 Sep 2024 15:39:27 +0000
Message-ID: <239615.c2364011699@nixpkgs.nixlore.dev>
In-Reply-To: <239615@nixpkgs.nixlore.dev>
References: <239615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239615#issuecomment-2364011699
X-GitHub-Login: jaymehta-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, setting the allow unfree and allow insecure env vars and running with nix-shell lets me use sublime4 just fine
