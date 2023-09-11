From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 23.3.0 -> 23.9.1
Date: Mon, 11 Sep 2023 14:37:15 +0000
Message-ID: <254530.c1714021344@nixpkgs.nixlore.dev>
In-Reply-To: <254530@nixpkgs.nixlore.dev>
References: <254530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254530#issuecomment-1714021344
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 254530` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- unstructured-api

  59 packages failed to build:

- baserow
- baserow.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- irrd
- irrd.dist
- lektor
- lektor.dist
- paperless-ngx
- python310Packages.altair
- python310Packages.altair.dist
- python310Packages.anywidget
- python310Packages.anywidget.dist
- python310Packages.bentoml
- python310Packages.bentoml.dist
- python310Packages.gradio
- python310Packages.gradio-client
- python310Packages.gradio-client.dist
- python310Packages.gradio.dist
- python310Packages.openllm
- python310Packages.openllm-client
- python310Packages.openllm-client.dist
- python310Packages.openllm-core
- python310Packages.openllm-core.dist
- python310Packages.openllm.dist
- streamlit (python310Packages.streamlit)
- streamlit.dist (python310Packages.streamlit.dist)
- python310Packages.unstructured-api-tools
- python310Packages.unstructured-api-tools.dist
- python310Packages.vega
- python310Packages.vega.dist
- python310Packages.watchfiles
- python310Packages.watchfiles.dist
- python311Packages.altair
- python311Packages.altair.dist
- python311Packages.anywidget
- python311Packages.anywidget.dist
- python311Packages.bentoml
- python311Packages.bentoml.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio.dist
- python311Packages.openllm
- python311Packages.openllm-client
- python311Packages.openllm-client.dist
- python311Packages.openllm-core
- python311Packages.openllm-core.dist
- python311Packages.openllm.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.unstructured-api-tools
- python311Packages.unstructured-api-tools.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.watchfiles
- python311Packages.watchfiles.dist
- strictdoc
- strictdoc.dist

  85 packages built:

- ansible-lint
- ansible-lint.dist
- black (python310Packages.black)
- black-macchiato (python310Packages.black-macchiato)
- black-macchiato.dist (python310Packages.black-macchiato.dist)
- black.dist (python310Packages.black.dist)
- blacken-docs
- blacken-docs.dist
- cwltool
- cwltool.dist
- nbqa
- nbqa.dist
- python310Packages.betterproto
- python310Packages.betterproto.dist
- python310Packages.cwl-upgrader
- python310Packages.cwl-upgrader.dist
- python310Packages.cwl-utils
- python310Packages.cwl-utils.dist
- python310Packages.detectron2
- python310Packages.detectron2.dist
- python310Packages.dirty-equals
- python310Packages.dirty-equals.dist
- python310Packages.flyingsquid
- python310Packages.flyingsquid.dist
- python310Packages.mypy-boto3-builder
- python310Packages.mypy-boto3-builder.dist
- python310Packages.pgmpy
- python310Packages.pgmpy.dist
- python310Packages.ptpython
- python310Packages.ptpython.dist
- python310Packages.pydantic-core
- python310Packages.pydantic-core.dist
- python310Packages.pytest-black
- python310Packages.pytest-black.dist
- python310Packages.pytest-examples
- python310Packages.pytest-examples.dist
- python310Packages.python-lsp-black
- python310Packages.python-lsp-black.dist
- python310Packages.schema-salad
- python310Packages.schema-salad.dist
- spyder (python310Packages.spyder)
- spyder.dist (python310Packages.spyder.dist)
- ufmt (python310Packages.ufmt)
- ufmt.dist (python310Packages.ufmt.dist)
- python311Packages.betterproto
- python311Packages.betterproto.dist
- python311Packages.black
- python311Packages.black-macchiato
- python311Packages.black-macchiato.dist
- python311Packages.black.dist
- python311Packages.cwl-upgrader
- python311Packages.cwl-upgrader.dist
- python311Packages.cwl-utils
- python311Packages.cwl-utils.dist
- python311Packages.detectron2
- python311Packages.detectron2.dist
- python311Packages.dirty-equals
- python311Packages.dirty-equals.dist
- python311Packages.flyingsquid
- python311Packages.flyingsquid.dist
- python311Packages.mypy-boto3-builder
- python311Packages.mypy-boto3-builder.dist
- python311Packages.pgmpy
- python311Packages.pgmpy.dist
- python311Packages.ptpython
- python311Packages.ptpython.dist
- python311Packages.pydantic-core
- python311Packages.pydantic-core.dist
- python311Packages.pytest-black
- python311Packages.pytest-black.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.python-lsp-black
- python311Packages.python-lsp-black.dist
- python311Packages.schema-salad
- python311Packages.schema-salad.dist
- python311Packages.spyder
- python311Packages.spyder.dist
- python311Packages.ufmt
- python311Packages.ufmt.dist
- rstfmt
- rstfmt.dist
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
