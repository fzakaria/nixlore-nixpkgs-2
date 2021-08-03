From: "hissssst" <hissssst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing erlang native interface
Date: Tue, 03 Aug 2021 18:44:48 +0000
Message-ID: <132572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132572
X-GitHub-Login: hissssst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
All erlang packages (except `erlangR22` and `erlangR21`) are missing `erl_interface.h` which is crucial for building native dependencies for erlang

### Expected behavior
`erlang`, `erlangR23`, `erlangR24` should have `erl_interface.h`

### Notify maintainers
@ankhers @Br1ght0ne @DianaOlympos @gleber @happysalada @yurrriq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132572
