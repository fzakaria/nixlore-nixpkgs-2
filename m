From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: DeepFilterNet (LADSPA plugin)
Date: Thu, 08 Jun 2023 12:23:56 +0000
Message-ID: <236646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236646
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

RNNoise but better (i.e. background noise removal for speech). The repo contains a python module, a CLI and a LADSPA plugin. The latter is by far the most interesting part and probably warrants packaging separately from the rest of the tools so it can be pulled in for use with pipewire's filter-chain module.

**Metadata**

* homepage URL: https://github.com/Rikorose/DeepFilterNet
* source URL: https://github.com/Rikorose/DeepFilterNet
* license: mit or apache2.0
* platforms: any(?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236646
