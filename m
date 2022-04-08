From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: Reticulum, a cryptography-based WAN protocol
Date: Fri, 08 Apr 2022 02:19:59 +0000
Message-ID: <167805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167805
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Reticulum is the cryptography-based networking stack for wide-area networks built on readily available hardware. It can operate even with very high latency and extremely low bandwidth. 

Reticulum allows you to build wide-area networks with off-the-shelf tools, and offers end-to-end encryption and connectivity, initiator anonymity, autoconfiguring cryptographically backed multi-hop transport, efficient addressing, unforgeable delivery acknowledgements and more.

Reticulum is a complete networking stack, and does not need IP or higher layers, although it is easy to use IP (with TCP or UDP) as the underlying carrier for Reticulum. It is therefore trivial to tunnel Reticulum over the Internet or private IP networks.

Having no dependencies on traditional networking stacks free up overhead that has been utilised to implement a networking stack built directly on cryptographic principles, allowing resilience and stable functionality in open and trustless networks.

No kernel modules or drivers are required. Reticulum runs completely in userland, and can run on practically any system that runs Python 3.

**Metadata**

* homepage URL:  https://github.com/markqvist/Reticulum
* source URL:  https://github.com/markqvist/Reticulum
* license: mit
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167805
