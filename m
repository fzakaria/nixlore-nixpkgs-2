From: "sonnyp" <sonnyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Sat, 11 Feb 2023 12:31:59 +0000
Message-ID: <208866.c1426756393@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1426756393
X-GitHub-Login: sonnyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole point is to have a very specific target env, so Flatpak + org.gnome.Sdk/org.gnome.Platform

It might sandbox but things will still break. Portals and permissions will be expected to work.
