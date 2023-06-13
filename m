From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: 22.11.2 -> 23.06.2
Date: Tue, 13 Jun 2023 12:59:32 +0000
Message-ID: <237558.c1589265439@nixpkgs.nixlore.dev>
In-Reply-To: <237558@nixpkgs.nixlore.dev>
References: <237558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237558#issuecomment-1589265439
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested btrfs snapshot. There are no new hardcode absolute paths introduced in this bump except the one from meson.build I think, but I don't think we have fixed all of the existing one right now :sweat_smile:

https://github.com/NixOS/nixpkgs/assets/20080233/f9b7d7a9-60c2-44a9-baea-ea99b6161e36
