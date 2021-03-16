From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: crate db
Date: Tue, 16 Mar 2021 15:49:59 +0000
Message-ID: <116533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116533
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> CrateDB is a distributed SQL database that makes it simple to store and analyze massive amounts of machine data in real-time.
>
> CrateDB offers the scalability and flexibility typically associated with a NoSQL database, is designed to run on inexpensive commodity servers and can be deployed and run on any sort of network - from personal computers to multi-region hybrid clouds.
>
> The smallest CrateDB clusters can easily ingest tens of thousands of records per second. The data can be queried, ad-hoc, in parallel across the whole cluster in real time.

**Metadata**

* main dependencies: Java >=11 and Python >=3.7
* build instrs: https://github.com/crate/crate/blob/master/devs/docs/basics.rst
* homepage URL: https://crate.io/
* source URL: on Github, https://github.com/crate/crate; tag name = `${version}`
* license: Apache-2.0
* platforms: `[x64 aarch64] && [linux windows mac]`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116533
