From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK 14 build fails with "output 'openjfx-modular-sdk-14-ga' is not allowed to refer to the following paths: openjdk-headless-11.0.8+10"
Date: Tue, 11 Aug 2020 01:55:38 +0000
Message-ID: <95117.c671678462@nixpkgs.nixlore.dev>
In-Reply-To: <95117@nixpkgs.nixlore.dev>
References: <95117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95117#issuecomment-671678462
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, somehow the `-ga` release fixes this, but I don't know how.
