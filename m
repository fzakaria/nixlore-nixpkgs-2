From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups: update hashedPassword in /etc/shadow
Date: Sat, 24 Dec 2022 18:20:50 +0000
Message-ID: <207593.c1364567758@nixpkgs.nixlore.dev>
In-Reply-To: <207593@nixpkgs.nixlore.dev>
References: <207593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207593#issuecomment-1364567758
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to reopen if you think this should be a change, but I think `users.mutableUsers = false;` achieves what is desired here.
