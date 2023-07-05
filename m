From: "gkanapathy" <gkanapathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: jello
Date: Wed, 05 Jul 2023 17:57:08 +0000
Message-ID: <241730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241730
X-GitHub-Login: gkanapathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**jello: Filter JSON and JSON Lines data with Python syntax**

jello is similar to jq in that it processes JSON and JSON Lines data except jello uses standard python dict and list syntax.

JSON or JSON Lines can be piped into jello via STDIN or can be loaded from a JSON file or JSON Lines files (JSON Lines are automatically slurped into a list of dictionaries). Once loaded, the data is available as a python list or dictionary object named ‘_’. Processed data can be output as JSON, JSON Lines, bash array lines, or a grep-able schema.

**Metadata**

* homepage URL: https://kellyjonbrazil.github.io/jello/
* source URL: https://github.com/kellyjonbrazil/jello
* license: MIT
* platforms: unix, linux, darwin, windows (anything with Python)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241730
