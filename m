From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 1.7.0 -> 2.2.0
Date: Tue, 11 Aug 2020 18:04:17 +0000
Message-ID: <94694.c672145683@nixpkgs.nixlore.dev>
In-Reply-To: <94694@nixpkgs.nixlore.dev>
References: <94694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94694#issuecomment-672145683
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssh-audit worked.
I test did not correctly.
To check, need run the command ssh 127.0.0.1 -p 2222, not this command ssh-audit 127.0.0.1 --port 2222
