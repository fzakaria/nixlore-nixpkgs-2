From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 25 Dec 2025 10:09:19 +0000
Message-ID: <216245.c3691263846@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3691263846
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I configured howdy services but sudo isn't using howdy
```
  services.howdy.enable = true;
  services.linux-enable-ir-emitter.enable = true;
```
https://github.com/user-attachments/assets/e69b60cd-eb90-40af-86cd-13a01db8aaad
