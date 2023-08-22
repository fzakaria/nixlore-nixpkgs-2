From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Tue, 22 Aug 2023 14:09:50 +0000
Message-ID: <208037.c1688264006@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1688264006
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the situation, I guess, we should be able to proceed with this change to improve the reliability for people who decide to opt-in, but we should probably show a warning or something. I don't have any strong opinion on that.
