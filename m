From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Sat, 07 Sep 2024 20:58:48 +0000
Message-ID: <90581.c2336444966@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-2336444966
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did is during the install phase, I copied over the xml configuration for my tablet. If you build the derivation, you can explore the result folder and find the default configurations. Copy the modified xml to config/usr
