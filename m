From: "asaidac" <asaidac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hcxtools doesn't build
Date: Mon, 14 Dec 2020 17:17:16 +0000
Message-ID: <106913.c744585389@nixpkgs.nixlore.dev>
In-Reply-To: <106913@nixpkgs.nixlore.dev>
References: <106913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106913#issuecomment-744585389
X-GitHub-Login: asaidac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make error (latest source release)
hcxpcapngtool.c:(.text+0x82ae): undefined reference to `PKCS5_PBKDF2_HMAC_SHA1'
collect2: error: ld returned 1 exit status
make: *** No rule to make target 'hcxpcapngtool', needed by 'build'.  Stop.
