From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bombono: update ffmpeg, fix iso generation
Date: Fri, 30 Apr 2021 15:40:46 +0000
Message-ID: <121289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121289
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



###### Motivation for this change

#120705 

###### Things done

**version:** `nixpkgs-check v0.1.0` on NixOS 20.09.3732.91b77fe6942, sandbox = "true"
**packages declared changed:** {"bombono"}
**manual tests declared performed:**
 * ✔ built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions

**complies with contributing.md:** ✔ yes
**package bombono:** ✔ continued building
**closure size for bombono:** 💚 increased by 62.8 MB, from 556.6 MB to 619.4 MB
**tests of bombono:** 😢 there are no tests
**binaries of bombono:**
  * *added binaries:*
    * 😢 .bombono-dvd-wrapped_ was not run

  * *updated binaries:*
    * ✔ bombono-dvd continued running successfully
    * 😢 mpeg2demux was not run

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121289
base-commit: c8dff328e51f62760bf646bc345e3aabcfd82046
