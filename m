From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Fri, 26 May 2023 21:02:19 +0000
Message-ID: <233836.c1564948358@nixpkgs.nixlore.dev>
In-Reply-To: <233836@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#issuecomment-1564948358
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with the problems on darwin, I have now reverted most of this PR and now it is just about repairing and enabling the docs on linux by default.
