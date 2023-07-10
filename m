From: "emmettbutler" <emmettbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Mon, 10 Jul 2023 18:59:23 +0000
Message-ID: <171136.c1629541779@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-1629541779
X-GitHub-Login: emmettbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arbv That config makes my auth experience a lot nicer ([commit](https://github.com/emmettbutler/emmettbutler/commit/fa5ac09598b6f5feb0be5d17b4748519c18c038e))! The long timeout on fingerprint reading and password checking is gone now. I'm using GDM. Thanks!
