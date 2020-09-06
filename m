From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sun, 06 Sep 2020 10:18:45 +0000
Message-ID: <97063.c687748423@nixpkgs.nixlore.dev>
In-Reply-To: <97063@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#issuecomment-687748423
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I've added `libqt5pas`, so now CudaText can be built with qt5 widgetset as well. And I've switched default widgetset from gtk2 to qt5, it looks a bit better for me.
