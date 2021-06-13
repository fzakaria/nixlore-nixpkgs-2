From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sun, 13 Jun 2021 20:17:29 +0000
Message-ID: <126656.c860264776@nixpkgs.nixlore.dev>
In-Reply-To: <126656@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#issuecomment-860264776
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on my system76 machine and all seems to work:
- `systemctl status system76-power` seems happy
- `system76-power --help` seems happy

@khumba and @SuperSandro2000, I believe I addressed all your review comments. I'd super appreciate it if you could take another look!
