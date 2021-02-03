From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: fix service
Date: Wed, 03 Feb 2021 13:29:41 +0000
Message-ID: <111695.c772506540@nixpkgs.nixlore.dev>
In-Reply-To: <111695@nixpkgs.nixlore.dev>
References: <111695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111695#issuecomment-772506540
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how to test this on CI since it's a driver for exactly one niche piece of hardware. Best you could do is check that the service actually starts but I don't think that will help much...
