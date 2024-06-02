From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs module for custom kernel
Date: Sun, 02 Jun 2024 15:52:21 +0000
Message-ID: <168987.c2143909797@nixpkgs.nixlore.dev>
In-Reply-To: <168987@nixpkgs.nixlore.dev>
References: <168987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168987#issuecomment-2143909797
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcachefs has been in the linux kernel since 6.7, so I assume this won't be an issue. `linuxPackages_latest` (6.9) as of now should work just fine.

Feel free to reopen if necessary.
