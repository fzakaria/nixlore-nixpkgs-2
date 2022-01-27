From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add ability to specify u2f/yubico cue prompt
Date: Thu, 27 Jan 2022 11:44:54 +0000
Message-ID: <156993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156993
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Currently, nixos contains modules for both u2f and yubico. u2f allows to specify that a prompt should be displayed using `cue`. `yubico` has no such option. 
Neither of them allows to set the prompt. It would be great if someone could add the ability to define a custom prompt as per https://man.archlinux.org/man/pam_u2f.8#OPTIONS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156993
