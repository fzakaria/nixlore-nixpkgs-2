From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.initrd.enable requires manual raid configuration instead of using udev
Date: Fri, 08 May 2026 08:53:00 +0000
Message-ID: <210210.c4405082852@nixpkgs.nixlore.dev>
In-Reply-To: <210210@nixpkgs.nixlore.dev>
References: <210210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210210#issuecomment-4405082852
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #333643

Confirmed by manually testing with https://github.com/NixOS/nixpkgs/pull/517834
