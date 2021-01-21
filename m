From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php73Extensions.maxminddb: 1.8.0 -> 1.9.0
Date: Thu, 21 Jan 2021 18:21:43 +0000
Message-ID: <110250.c764845066@nixpkgs.nixlore.dev>
In-Reply-To: <110250@nixpkgs.nixlore.dev>
References: <110250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110250#issuecomment-764845066
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it would need to smartly simplify the attrpath (like pick the shortest one maybe), but it doesn't do that right now.
