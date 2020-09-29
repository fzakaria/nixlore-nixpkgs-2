From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFP: Lomiri (Unity8) desktop environment
Date: Tue, 29 Sep 2020 11:05:01 +0000
Message-ID: <99090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99090
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
> A convergent desktop environment.

![img.png](https://unity8.io/img.png)

Canonicals previously-abandoned DE, picked up by the community and renamed to "Lomiri". It's Qt5-based and runs on Wayland via Mir.

Main point of interest for me is *eventually* using it on my PinePhone that I intended to run NixOS on (soon:tm:), but as a convergent DE it's supposed to be usable on desktops too. UB Touch is the de-facto showcase distro using Lomiri, Manjaro started distributing PP builds bundled with Lomiri recently and afaict postmarketOS is working on supporting it too. It is easily the smoothest-handling FOSS DE for Linux phones right now. (IMO anyway :stuck_out_tongue:)

**Metadata**

* homepage URL: https://lomiri.com/
* source URL:
  - https://github.com/ubports/unity8 (UBports version)
  - https://gitlab.com/ubports/development/core/lomiri ("the upstream for packaging Lomiri outside of Ubuntu Touch")
* license: gpl3
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99090
