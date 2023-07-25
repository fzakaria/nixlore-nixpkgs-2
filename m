From: "markus-heinrich" <markus-heinrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sogo module: fix nginx proxy_buffer config
Date: Tue, 25 Jul 2023 18:23:58 +0000
Message-ID: <245422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245422
X-GitHub-Login: markus-heinrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Login does not work after successful authentication with LDAP backend, c.f. https://forum.iredmail.org/post82460.html#p82460.

Resolved by #229271.

### Notify maintainers
@ajs124  @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245422
