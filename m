From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: bump, use a separate user and redis instance
Date: Wed, 16 Feb 2022 19:02:51 +0000
Message-ID: <159538.c1042043853@nixpkgs.nixlore.dev>
In-Reply-To: <159538@nixpkgs.nixlore.dev>
References: <159538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159538#issuecomment-1042043853
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This went larger than I expected to ensure that both old and new Redis instances are supported and users can configure that. I have also renamed `http-port` to our usual naming convention.
