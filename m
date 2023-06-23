From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Fri, 23 Jun 2023 11:53:38 +0000
Message-ID: <235081.c1604174573@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#issuecomment-1604174573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `(python3.pkgs.toPythonModule apache-airflow)`.
