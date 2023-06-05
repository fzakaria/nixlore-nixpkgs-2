From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon module regression 23.05
Date: Mon, 05 Jun 2023 13:17:26 +0000
Message-ID: <236085.c1576787593@nixpkgs.nixlore.dev>
In-Reply-To: <236085@nixpkgs.nixlore.dev>
References: <236085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236085#issuecomment-1576787593
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we remove this assertion, there may be scenarios where the user may not fully configure the database in Mastodon.
Can you give me your PostgreSQL service configuration?
