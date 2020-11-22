From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 246.4 -> 246.6
Date: Sun, 22 Nov 2020 16:16:55 +0000
Message-ID: <97989.c731771488@nixpkgs.nixlore.dev>
In-Reply-To: <97989@nixpkgs.nixlore.dev>
References: <97989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97989#issuecomment-731771488
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting point releases to 20.09 is fine.

@mmilata can you open a PR against `staging-20.09` with a `cherry-pick -x` of these commits?
