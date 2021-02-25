From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 25 Feb 2021 05:57:48 +0000
Message-ID: <112477.c785635046@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-785635046
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DianaOlympos I've checked again, and I need precisions on what you are suggesting.
buildMix is using mix release and passing nodeDependencies externally.
I'm not sure how to do it differently. If you have a suggestion, I'm open.
