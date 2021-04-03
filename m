From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: add bigquery-grafana plugin
Date: Sat, 03 Apr 2021 19:31:46 +0000
Message-ID: <118405.r627481328@nixpkgs.nixlore.dev>
In-Reply-To: <118405@nixpkgs.nixlore.dev>
References: <118405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118405#pullrequestreview-627481328
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commit message should be:

```
grafanaPlugins.doitintl-bigquery-datasource: init at 2.0.1
```

to match the CONTRIBUTING.md guidelines (and make ofBorg build the correct thing)

@ofborg build grafanaPlugins.bigquery-grafana
