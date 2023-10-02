From: "Conan-Kudo" <Conan-Kudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pagure
Date: Mon, 02 Oct 2023 12:43:19 +0000
Message-ID: <258578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258578
X-GitHub-Login: Conan-Kudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Pagure is a lightweight Git forge built on Flask and pygit2. A distinguishing feature of Pagure from other forges is its open data model. Not only is the project code available as a git repository, but project documentation; pull requests; and issues are in git repositories that can be cloned and modified locally. This allows projects to also easily move across instances, as well as allowing hybrid offline/online work in batches by project maintainers. Another unique feature is the ability to create pull requests where the source repository is somewhere else. These remote pull requests can be pointed to any Git repo anywhere and Pagure can track it for merging.

**Metadata**

* homepage URL: https://pagure.io/pagure
* source URL: https://pagure.io/pagure
* license: GPL-2.0-or-later
* platforms: linux, unix (and probably darwin? I don't know if someone wants to run this on there, but it is Python...)

**Other notes**

* docs URL: https://docs.pagure.org/pagure/
* releases URL: https://releases.pagure.org/pagure/
* reference packaging: 
  * Fedora: https://src.fedoraproject.org/rpms/pagure
  * openSUSE: https://code.opensuse.org/package/pagure

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258578
