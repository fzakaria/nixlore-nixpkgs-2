From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uptime-kuma: add option to enable apprise support
Date: Fri, 30 Dec 2022 19:32:31 +0000
Message-ID: <208038.r1233230616@nixpkgs.nixlore.dev>
In-Reply-To: <208038@nixpkgs.nixlore.dev>
References: <208038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208038#pullrequestreview-1233230616
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this should be part of a additionalPackages or something like this option module, I don't want to have `apprise` in my unit for this kind of service personally.
