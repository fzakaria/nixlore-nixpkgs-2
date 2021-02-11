From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] virtualbox: 6.1.16 -> 6.1.18
Date: Thu, 11 Feb 2021 12:11:57 +0000
Message-ID: <112744.c777407949@nixpkgs.nixlore.dev>
In-Reply-To: <112744@nixpkgs.nixlore.dev>
References: <112744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112744#issuecomment-777407949
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfroche Can you also cherry pick https://github.com/NixOS/nixpkgs/pull/112762/commits/5e56f17907262ba681754c4f527f552515cc0f16 to unbreak VirtualBox on Linux 5.10. I've tested that this works (compiled and running VBox on 5.10 right now).
