From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hosts: force adding hostname to ::1 causes issues with dnsmasq
Date: Sun, 20 Nov 2022 22:26:59 +0000
Message-ID: <202097.c1321260489@nixpkgs.nixlore.dev>
In-Reply-To: <202097@nixpkgs.nixlore.dev>
References: <202097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202097#issuecomment-1321260489
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! This almost seems like a bug in dnsmasq (because it's not also returning 127.0.0.1)
