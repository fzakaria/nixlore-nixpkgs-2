From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA-Team: tend to build and test infrastructure
Date: Wed, 17 May 2023 13:53:34 +0000
Message-ID: <232435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232435
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tend to build and test infrastructure

This issue tracks the feature-level work done to set up reliable build and test infrastructure for CUDA-related Nixpkgs software.

- [ ] Find more permanent build infrastructure to replace volunteer CPU-time to better populate our current Cachix binary cache.
- [ ] Investigate options like https://github.com/NixOS/nixpkgs/issues/225912 or including impure tests in `passthru` to enable tests which are indicative of runtime behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232435
