From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 21:50:24 +0000
Message-ID: <134618.c927187169@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-927187169
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Thank you. I have fixed the typos and added a small example to show how the variable are used.
I'm also planning on updating the NixOS manual about this change, but I will probably do it in another PR.

@erikarvstedt I noticed the test is flaky, too. I'm looking into this, now.
