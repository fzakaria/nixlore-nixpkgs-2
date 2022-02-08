From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update easyeffects to 6.2.1
Date: Tue, 08 Feb 2022 16:19:17 +0000
Message-ID: <155588.c1032802554@nixpkgs.nixlore.dev>
In-Reply-To: <155588@nixpkgs.nixlore.dev>
References: <155588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155588#issuecomment-1032802554
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With pipewire 0.3.44 onwards, easyeffects before 6.2.2 will just SIGSEGV on launch, making the package broken.
