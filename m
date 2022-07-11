From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: voms-clients
Date: Mon, 11 Jul 2022 16:24:34 +0000
Message-ID: <181134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181134
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
_Relevant VOMS client suite in Java_

Comparison to `voms`:
| | voms | voms-clients |
|-|-|-|
| version number | 2.x | 3.x |
| language | C++ | Java |
| providing | server, client, C/C++ API | client |
| VOMS client used on LXPLUS | :x: | :o: |

Problem encountered: I have no experience packaging a Maven-based Java application, nor can I find an example in Nixpkgs.

**Metadata**

* homepage URL: https://github.com/italiangrid/voms-clients
* source URL: https://github.com/italiangrid/voms-clients
* license: asl20
* platforms: unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181134
