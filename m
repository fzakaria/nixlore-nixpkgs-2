From: "jobojeha" <jobojeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utf8cpp: init at 3.1.1
Date: Sun, 21 Jun 2020 12:29:59 +0000
Message-ID: <89276.c647121821@nixpkgs.nixlore.dev>
In-Reply-To: <89276@nixpkgs.nixlore.dev>
References: <89276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89276#issuecomment-647121821
X-GitHub-Login: jobojeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk Oh yes thats perfect. Thanks for your proposed changes! 😄  I pushed them now. I originally disabled tests because I looked into the build instructions over in the Arch PKGBUILD and with enabled tests it wasn't recognized by paraview as a dependency at first. I forgot about the doChecks, so I guess thats why.
