From: "Preisschild" <Preisschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace wrecker/stern with stern/stern in nixpkgs.stern
Date: Wed, 16 Dec 2020 09:37:58 +0000
Message-ID: <107015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107015
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should replace the discontinued [wrecker/stern](https://github.com/wercker/stern) source with the more active fork [stern/stern](https://github.com/stern/stern).

wrecker/stern hasn't received any commits since 2019.
The maintainer of stern doesn't work at wercker anymore, and it seems no one else there is maintaining it (wercker/stern#140).

The community has since moved to stern/stern with improvements to the original source.


**Project description**
_Multi pod and container log tailing for Kubernetes_

**Metadata**

* homepage URL: https://github.com/stern/stern
* source URL: https://github.com/stern/stern
* license: Apache-2.0
* platforms: unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107015
