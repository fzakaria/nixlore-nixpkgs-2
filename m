From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.schema-salad: 8.4.20230213094415 -> 8.4.20230606143604
Date: Tue, 16 May 2023 08:21:25 +0000
Message-ID: <231423.c1549216645@nixpkgs.nixlore.dev>
In-Reply-To: <231423@nixpkgs.nixlore.dev>
References: <231423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231423#issuecomment-1549216645
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/zyy2ksf3ihmlysw8padar6yyig6p55w5-python3.10-schema-salad-8.4.20230511084951/bin/.schema-salad-doc-wrapped", line 6, in <module>
    from schema_salad.makedoc import main
  File "/nix/store/zyy2ksf3ihmlysw8padar6yyig6p55w5-python3.10-schema-salad-8.4.20230511084951/lib/python3.10/site-packages/schema_salad/makedoc.py", line 29, in <module>
    from .schema import avro_field_name, extend_and_specialize, get_metaschema
  File "/nix/store/zyy2ksf3ihmlysw8padar6yyig6p55w5-python3.10-schema-salad-8.4.20230511084951/lib/python3.10/site-packages/schema_salad/schema.py", line 22, in <module>
    from pkg_resources import resource_stream
ModuleNotFoundError: No module named 'pkg_resources'
```
