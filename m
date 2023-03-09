From: "zetashift" <zetashift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EdgeDB
Date: Thu, 09 Mar 2023 17:10:26 +0000
Message-ID: <179635.c1462437552@nixpkgs.nixlore.dev>
In-Reply-To: <179635@nixpkgs.nixlore.dev>
References: <179635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179635#issuecomment-1462437552
X-GitHub-Login: zetashift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, `edgedb-cli` is THE way to get EdgeDB and run an instance:

```
The edgedb command-line interface (CLI) provides an idiomatic way to install EdgeDB, spin up local instances, open a REPL, execute queries, manage auth roles, introspect schema, create migrations, and more.

---


Once installed, the edgedb command can be used to install, uninstall, upgrade, and interact with EdgeDB server instances.

You can uninstall EdgeDB server or remove the edgedb command at any time.
```

From: https://www.edgedb.com/docs/cli/index
