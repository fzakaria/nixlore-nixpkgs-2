From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: init at 5.0
Date: Thu, 29 Jun 2023 22:25:25 +0000
Message-ID: <240537.c1613877360@nixpkgs.nixlore.dev>
In-Reply-To: <240537@nixpkgs.nixlore.dev>
References: <240537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240537#issuecomment-1613877360
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, yeah every project worked, but actual "saving as" was broken. I had to add a few dependencies to solve this (pango, atk, harfbuzz).
