From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sat, 16 Sep 2023 16:16:35 +0000
Message-ID: <253004.c1722262622@nixpkgs.nixlore.dev>
In-Reply-To: <253004@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#issuecomment-1722262622
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I've applied your suggestions, but I'm struggling with adding the `.sql` files to the schemainspect's distribution. The line in the `sql_import.patch` in `schemainspect` should add them, but it seems like it's ignored
