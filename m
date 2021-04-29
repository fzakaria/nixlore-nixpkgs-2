From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Thu, 29 Apr 2021 02:01:01 +0000
Message-ID: <120536.c828892689@nixpkgs.nixlore.dev>
In-Reply-To: <120536@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#issuecomment-828892689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a commit that fixes two deprecation warnings, that we got since moving to mosquitto 2.0.
