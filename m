From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.29 -> 7.2.31, 7.3.16 -> 7.3.19, 7.4.6 -> 7.4.7
Date: Thu, 25 Jun 2020 16:17:31 +0000
Message-ID: <91495.c649669301@nixpkgs.nixlore.dev>
In-Reply-To: <91495@nixpkgs.nixlore.dev>
References: <91495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91495#issuecomment-649669301
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume I found the culprit: php/php-src@93a9b56

Let's hope that this commit applies to 7.2 and 7.3 and we can merge.
