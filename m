From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.openpyxl: 3.1.1 -> 3.1.2
Date: Mon, 24 Apr 2023 09:03:58 +0000
Message-ID: <223644.c1519672062@nixpkgs.nixlore.dev>
In-Reply-To: <223644@nixpkgs.nixlore.dev>
References: <223644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223644#issuecomment-1519672062
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223644` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages failed to build:

- databricks-sql-cli
- databricks-sql-cli.dist
- dvc
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist
- glasgow
- glasgow.dist
- python310Packages.databricks-sql-connector
- python310Packages.databricks-sql-connector.dist
- python310Packages.django-import-export
- python310Packages.django-import-export.dist
- python310Packages.niaaml
- python310Packages.niaaml.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python311Packages.atsim_potentials
- python311Packages.atsim_potentials.dist
- python311Packages.databricks-sql-connector
- python311Packages.databricks-sql-connector.dist
- python311Packages.django-import-export
- python311Packages.django-import-export.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- strictdoc
- strictdoc.dist

  103 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-later.dist (python310Packages.ansible-later.dist)
- ansible-lint (python310Packages.ansible-lint)
- ansible-lint.dist (python310Packages.ansible-lint.dist)
- ansible.dist (ansible_2_14.dist ,python310Packages.ansible-core.dist)
- ansible_2_12
- ansible_2_12.dist
- ansible_2_13
- ansible_2_13.dist
- arelle (python310Packages.arelle)
- arelle.dist (python310Packages.arelle.dist)
- arelle.doc (python310Packages.arelle.doc)
- csvkit
- csvkit.dist
- kargo
- kargo.dist
- nextpnr
- nextpnrWithGui
- openai-full
- openai-full.dist
- python310Packages.agate-excel
- python310Packages.agate-excel.dist
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible.dist
- python310Packages.apycula
- python310Packages.apycula.dist
- python310Packages.arelle-headless
- python310Packages.arelle-headless.dist
- python310Packages.arelle-headless.doc
- python310Packages.atsim_potentials
- python310Packages.atsim_potentials.dist
- python310Packages.awswrangler
- python310Packages.awswrangler.dist
- python310Packages.niaarm
- python310Packages.niaarm.dist
- python310Packages.nianet
- python310Packages.nianet.dist
- python310Packages.niapy
- python310Packages.niapy.dist
- python310Packages.openpyxl
- python310Packages.openpyxl.dist
- python310Packages.pandas-stubs
- python310Packages.pandas-stubs.dist
- python310Packages.python-benedict
- python310Packages.python-benedict.dist
- python310Packages.scikit-rf
- python310Packages.scikit-rf.dist
- python310Packages.sphinxcontrib-excel-table
- python310Packages.sphinxcontrib-excel-table.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
- python311Packages.agate-excel
- python311Packages.agate-excel.dist
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-later
- python311Packages.ansible-later.dist
- python311Packages.ansible-lint
- python311Packages.ansible-lint.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible.dist
- python311Packages.apycula
- python311Packages.apycula.dist
- python311Packages.arelle
- python311Packages.arelle-headless
- python311Packages.arelle-headless.dist
- python311Packages.arelle-headless.doc
- python311Packages.arelle.dist
- python311Packages.arelle.doc
- python311Packages.awswrangler
- python311Packages.awswrangler.dist
- python311Packages.niaaml
- python311Packages.niaaml.dist
- python311Packages.niaarm
- python311Packages.niaarm.dist
- python311Packages.niapy
- python311Packages.niapy.dist
- python311Packages.openpyxl
- python311Packages.openpyxl.dist
- python311Packages.python-benedict
- python311Packages.python-benedict.dist
- python311Packages.scikit-rf
- python311Packages.scikit-rf.dist
- python311Packages.sphinxcontrib-excel-table
- python311Packages.sphinxcontrib-excel-table.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- seahub
- visidata
- visidata.dist
