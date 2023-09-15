From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: llm (the Simon Willison one)
Date: Fri, 15 Sep 2023 16:42:33 +0000
Message-ID: <255320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255320
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

github page says:
`A CLI utility and Python library for interacting with Large Language Models, both via remote APIs and models that can be installed and run on your own machine.`

There are several tools like this; this is the nicest I've seen so far.

I've had a look at packaging this but  can't get it to run on `nixos`, even just with a `venv` and installing it via `pip` - various issues with `pydantic` and  `typing-extensions`.

**Metadata**

* homepage URL: https://github.com/simonw/llm
* source URL: https://github.com/simonw/llm
* license: apache
* platforms: python

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255320
