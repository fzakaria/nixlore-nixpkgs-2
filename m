From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask-wtf: 1.0.1 -> 1.1.1
Date: Mon, 06 Feb 2023 05:52:20 +0000
Message-ID: <214881.c1418553887@nixpkgs.nixlore.dev>
In-Reply-To: <214881@nixpkgs.nixlore.dev>
References: <214881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214881#issuecomment-1418553887
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214881` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build and are new build failures:

- apache-airflow: log was empty
- (python310Packages.apache-airflow): log was empty
- pgadmin4: log was empty
- python310Packages.flask-admin: plain log <https://termbin.com/qxvh>
- python310Packages.flask-appbuilder: plain log <https://termbin.com/a2t4>
- python310Packages.ihatemoney: log was empty
- python311Packages.apache-airflow: log was empty
- python311Packages.flask-admin: log was empty
- python311Packages.flask-appbuilder: plain log <https://termbin.com/xhhv>
- python311Packages.flask-mongoengine: log was empty
- python311Packages.ihatemoney: log was empty

7 packages built:

- archivy
- calibre-web
- changedetection-io
- python310Packages.flask-mongoengine
- python310Packages.flask-security-too
- python310Packages.flask-wtf
- python311Packages.flask-wtf
