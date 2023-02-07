From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: bootstrap headless variant with headless openjdk
Date: Tue, 07 Feb 2023 00:47:58 +0000
Message-ID: <213812.c1419999839@nixpkgs.nixlore.dev>
In-Reply-To: <213812@nixpkgs.nixlore.dev>
References: <213812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213812#issuecomment-1419999839
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any inside knowledge, but I would be pretty surprised if bootstrapping required anything but a headless JDK, regardless of whether the JDK being built is headless or not.  Definitely worth a try.
