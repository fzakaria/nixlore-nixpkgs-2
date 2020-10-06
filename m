From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] zoneminder: fix CVE-2020-25729
Date: Tue, 06 Oct 2020 23:03:08 +0000
Message-ID: <99911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99911
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Relates to #99873

(cherry picked from commit fb963742337d0b4b471def8f8fb6d28437e09059)

###### Things done

Only compiled the binary due to lack of a test on 20.03.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99911
base-commit: 06ce0d954b659c60221ee1dda5270a083e52e681
