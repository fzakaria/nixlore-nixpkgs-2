From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: path now requires conversion to a string
Date: Fri, 11 Sep 2020 13:40:15 +0000
Message-ID: <97438.c691101547@nixpkgs.nixlore.dev>
In-Reply-To: <97438@nixpkgs.nixlore.dev>
References: <97438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97438#issuecomment-691101547
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied that snippet from the systemd module, so I assumed that /sbin was included for a reason, but if the binaries are always copied over then it shouldn't matter anyways.
