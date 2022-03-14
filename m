From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 41.3 -> 41.4
Date: Mon, 14 Mar 2022 01:18:04 +0000
Message-ID: <164051.r908218941@nixpkgs.nixlore.dev>
In-Reply-To: <164051@nixpkgs.nixlore.dev>
References: <164051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164051#pullrequestreview-908218941
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://gitlab.gnome.org/GNOME/evince//-/compare/41.3...41.4

Tested pantheon.evince on x86_64-linux with the steps mentioned in https://gitlab.gnome.org/GNOME/evince/-/issues/965#note_1363067

Result of `nixpkgs-review pr 164051` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnome.gnome-documents

  6 packages built:

- denemo
- evince (gnome.evince)
- glom
- gnome.gnome-books
- gnome.sushi
- pantheon.evince

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
