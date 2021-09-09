From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman: Add support for rootless sockets
Date: Thu, 09 Sep 2021 18:32:58 +0000
Message-ID: <137212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137212
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the podman package doesn't install a user podman systemd socket. Adding support for user this would make it possible to use docker-compose with rootless podman containers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137212
