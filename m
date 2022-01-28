From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlibWithCuda: init at 0.1.75
Date: Fri, 28 Jan 2022 18:27:27 +0000
Message-ID: <157055.c1024495788@nixpkgs.nixlore.dev>
In-Reply-To: <157055@nixpkgs.nixlore.dev>
References: <157055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157055#issuecomment-1024495788
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling from source is pretty nasty with these ones. iirc building tensorflow from source is over 24 cpu-hours. Last time I had to debug that derivation I had to create an ec2 instance with as many cores as I could find.
