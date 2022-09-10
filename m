From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.flask-wtf: fix failing build
Date: Sat, 10 Sep 2022 13:46:57 +0000
Message-ID: <190680.c1242732838@nixpkgs.nixlore.dev>
In-Reply-To: <190680@nixpkgs.nixlore.dev>
References: <190680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190680#issuecomment-1242732838
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 190680` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- apache-airflow
- python310Packages.apache-airflow
- python39Packages.apache-airflow

  5 packages failed to build:

- pgadmin4
- python310Packages.flask-admin
- python310Packages.ihatemoney
- python39Packages.flask-admin
- python39Packages.ihatemoney

  10 packages built:

- archivy
- calibre-web
- python310Packages.flask-appbuilder
- python310Packages.flask-mongoengine
- python310Packages.flask-security-too
- python310Packages.flask-wtf
- python39Packages.flask-appbuilder
- python39Packages.flask-mongoengine
- python39Packages.flask-security-too
- python39Packages.flask-wtf
