From: "jesuslopac" <jesuslopac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add plpython2u and plpython3u
Date: Mon, 04 Jul 2022 17:36:44 +0000
Message-ID: <180147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180147
X-GitHub-Login: jesuslopac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add plpython to nix store

The language named plpythonu implements PL/Python based on the default Python language variant, which is currently Python 2. (This default is independent of what any local Python installations might consider to be their “default”, for example, what /usr/bin/python might be.) The default will probably be changed to Python 3 in a distant future release of PostgreSQL, depending on the progress of the migration to Python 3 in the Python community.


* homepage URL: https://www.postgresql.org
* source URL: https://www.postgresql.org/docs/current/plpython-python23.html
* license: [mit, bsd, gpl2+ , ...](https://opensource.org/licenses/postgresql)
* platforms: unix, linux, darwin, macOS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180147
