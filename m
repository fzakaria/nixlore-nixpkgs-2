From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signald 0.23.2
Date: Thu, 02 Feb 2023 18:28:39 +0000
Message-ID: <214234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214234
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: signald
current version: 0.23.0
desired version: 0.23.1 (0.23.2 is the latest version upstream)

###### Notify maintainers

maintainers: @expipiplus1, @Ma27 

###### Note for maintainers

My setup is being affected by https://gitlab.com/signald/signald/-/issues/345 and upstream believes this has been fixed in 0.23.1. They've since released 0.23.2, so maybe it makes sense just to jump straight to that. I've been trying to override this in my local configuration, but I'm not familiar enough (yet) with Gradle+Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214234
