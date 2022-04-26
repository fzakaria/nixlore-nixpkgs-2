From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensmtpd: support cross compile
Date: Tue, 26 Apr 2022 17:47:26 +0000
Message-ID: <170379.c1110081568@nixpkgs.nixlore.dev>
In-Reply-To: <170379@nixpkgs.nixlore.dev>
References: <170379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170379#issuecomment-1110081568
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build issue on aarch64-linux seems to me to be unrelated to this PR. I'm going to land this for now, feel free to let me know if the build failure on aarch64-linux is actually a regression and we should revert this change :)
