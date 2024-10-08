From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 08 Oct 2024 10:07:43 +0000
Message-ID: <208780.c2399425868@nixpkgs.nixlore.dev>
In-Reply-To: <208780@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#issuecomment-2399425868
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now I understand, you don't apply sandboxing at all if there's a hook present.
