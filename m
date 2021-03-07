From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home group-readable
Date: Sun, 07 Mar 2021 19:00:40 +0000
Message-ID: <115317.c792333778@nixpkgs.nixlore.dev>
In-Reply-To: <115317@nixpkgs.nixlore.dev>
References: <115317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115317#issuecomment-792333778
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't nginx's user part of the nextcloud group now? Or am I misunderstanding the issue you're having? :)

It is in the same group, but 700 is not readable my nextcloud group members but only nextcloud users.
