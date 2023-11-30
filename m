From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Thu, 30 Nov 2023 18:05:10 +0000
Message-ID: <242313.c1834294460@nixpkgs.nixlore.dev>
In-Reply-To: <242313@nixpkgs.nixlore.dev>
References: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313#issuecomment-1834294460
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is not present for all bluetooth LE devices apparently, I have a pointing device that is working just fine, whereas my keyboard with ZMK firmware doesn't 
I'm starting to think this might be an issue with the clients bluetooth stack, perhaps zephyros
