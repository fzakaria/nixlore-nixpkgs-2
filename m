From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom-stable: init at v1.1
Date: Thu, 23 Mar 2023 20:06:47 +0000
Message-ID: <217250.c1481824129@nixpkgs.nixlore.dev>
In-Reply-To: <217250@nixpkgs.nixlore.dev>
References: <217250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217250#issuecomment-1481824129
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you mean, flashrom-stable won't be a drop-in replacement of flashrom in the future?

Given that this is a fork, flashrom-stable might go different directions. APIs and functionality might differ more and more, which is already the case for the functionality part. So I don't want to couple these together.
