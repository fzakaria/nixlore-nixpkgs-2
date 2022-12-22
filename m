From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [lib/systems/parse.nix] openExecFormat and openKernelFamily have the same definition.
Date: Thu, 22 Dec 2022 15:33:17 +0000
Message-ID: <207281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207281
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit ad78ba1efaecc55d1ca8db6975c9b6d939aa28dc introduced `openExecFormat` and `openKernelFamily` in [lib/systems/parse.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/parse.nix#L241-L276) with the same definition. Is this indented or is this a copy-paste-error? If this is indented, perhaps a comment might be useful.

### Notify maintainers
@Ericson2314 @matthewbauer @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207281
