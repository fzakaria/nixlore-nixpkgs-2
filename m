From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: pam_ssh_agent_auth: Support ed25519-sk
Date: Fri, 14 Oct 2022 08:59:08 +0000
Message-ID: <195942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195942
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora has a series of [patches](https://src.fedoraproject.org/rpms/openssh/tree/rawhide) for building `pam_ssh_agent_auth` together with `openssh`, which support `ed25519-sk` (FIDO security key).

Could we use these patches in NixOS?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195942
