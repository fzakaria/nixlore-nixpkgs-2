From: "gloopsies" <gloopsies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: atlasgo
Date: Sat, 05 Aug 2023 18:25:55 +0000
Message-ID: <247368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247368
X-GitHub-Login: gloopsies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

# Atlas: A modern tool for managing database schemas

Atlas is a language-agnostic tool for managing and migrating database schemas using modern DevOps principles. It offers two workflows:
- Declarative: Similar to Terraform, Atlas compares the current state of the database to the desired state, as defined in an [HCL](https://atlasgo.io/atlas-schema/hcl), [SQL](https://atlasgo.io/atlas-schema/sql), or [ORM](https://atlasgo.io/atlas-schema/external) schema. Based on this comparison, it generates and executes a migration plan to transition the database to its desired state.
- Versioned: Unlike other tools, Atlas automatically plans schema migrations for you. Users can describe their desired database schema in [HCL](https://atlasgo.io/atlas-schema/hcl), [SQL](https://atlasgo.io/atlas-schema/sql), or their chosen [ORM](https://atlasgo.io/atlas-schema/external), and by utilizing Atlas, they can plan, lint, and apply the necessary migrations to the database.

**Metadata**

* homepage URL: https://atlasgo.io/declarative
* source URL: https://github.com/ariga/atlas
* license: apache
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247368
