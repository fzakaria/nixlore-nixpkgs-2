From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexia: 0.9.10 -> 0.9.11
Date: Tue, 27 Jul 2021 14:37:02 +0000
Message-ID: <131614.c887567927@nixpkgs.nixlore.dev>
In-Reply-To: <131614@nixpkgs.nixlore.dev>
References: <131614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131614#issuecomment-887567927
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Successfully installed homeassistant-2021.7.4
/tmp/nix-build-homeassistant-2021.7.4.drv-0/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j0xhm8x1nw07d7dz75jvchcjg7ff72z4-homeassistant-2021.7.4
patching script interpreter paths in /nix/store/j0xhm8x1nw07d7dz75jvchcjg7ff72z4-homeassistant-2021.7.4
checking for references to /tmp/nix-build-homeassistant-2021.7.4.drv-0/ in /nix/store/j0xhm8x1nw07d7dz75jvchcjg7ff72z4-homeassistant-2021.7.4...
Rewriting #!/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/bin/python3.9 to #!/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5
wrapping `/nix/store/j0xhm8x1nw07d7dz75jvchcjg7ff72z4-homeassistant-2021.7.4/bin/hass'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
mkdir: cannot create directory ‘/build/media’: No such file or directory
```
