From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.marshmallow-sqlalchemy: 0.26.1 -> 0.27.0
Date: Mon, 31 Jan 2022 18:17:50 +0000
Message-ID: <154257.r868247537@nixpkgs.nixlore.dev>
In-Reply-To: <154257@nixpkgs.nixlore.dev>
References: <154257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154257#pullrequestreview-868247537
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in downstream deps

```
https://github.com/NixOS/nixpkgs/pull/154257

4 packages failed to build:
apache-airflow python310Packages.apache-airflow python310Packages.flask-appbuilder python39Packages.flask-appbuilder

2 packages built:
python310Packages.marshmallow-sqlalchemy python39Packages.marshmallow-sqlalchemy
```
