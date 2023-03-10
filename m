From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd: rework configuration flags
Date: Fri, 10 Mar 2023 13:00:22 +0000
Message-ID: <220476.c1463770905@nixpkgs.nixlore.dev>
In-Reply-To: <220476@nixpkgs.nixlore.dev>
References: <220476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220476#issuecomment-1463770905
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Defaults are already added by the upstream configure script (see below).

Make sense, now I understand. Maybe just rename `hardwareSupport` to `extraHardwareSupport` to make it more obvious?
