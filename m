From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana Mimir
Date: Sun, 24 Apr 2022 11:20:12 +0000
Message-ID: <170083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170083
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Grafana Mimir](https://github.com/grafana/mimir) provides horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. 

**Metadata**

* homepage URL: https://grafana.com/oss/mimir/
* source URL: https://github.com/grafana/mimir
* license: AGPL-3.0
* platforms: unix

I'll be using this issue to track my progress.

- [x] Package Mimir
- [ ] Write a NixOS module to run Mimir in [monolithic mode](https://grafana.com/docs/mimir/latest/operators-guide/architecture/deployment-modes/#monolithic-mode)
- [ ] Write NixOS modules for the multiple components of Mimir to run in [microservices mode](https://grafana.com/docs/mimir/latest/operators-guide/architecture/deployment-modes/#microservices-mode)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170083
