From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: update license
Date: Fri, 23 Apr 2021 01:12:26 +0000
Message-ID: <120193.c825313779@nixpkgs.nixlore.dev>
In-Reply-To: <120193@nixpkgs.nixlore.dev>
References: <120193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120193#issuecomment-825313779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 120193` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- hash-slinger
- python38Packages.textacy
- python38Packages.zake
- python39Packages.textacy
- python39Packages.zake

  4 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.fastapi: log was empty
- python39Packages.fastapi: log was empty
- theharvester: log was empty

  48 packages failed to build and are new build failures:

- appdaemon: log was empty
- b4: log was empty
- electrum: log was empty
- grab-site: log was empty
- home-assistant: log was empty
- jellyfin-mpv-shim: log was empty
- ldeep: log was empty
- patroni: log was empty
- python38Packages.ansible-kernel: log was empty
- python38Packages.ansible-runner: log was empty
- python38Packages.cassandra-driver: log was empty
- python38Packages.exchangelib: log was empty
- python38Packages.flask-appbuilder: log was empty
- python38Packages.kazoo: log was empty
- python38Packages.localzone: log was empty
- python38Packages.lsassy: log was empty
- python38Packages.patator: log was empty
- python38Packages.salmon-mail: log was empty
- python38Packages.spacy: log was empty
- python38Packages.thinc: log was empty
- python39Packages.aioambient: log was empty
- python39Packages.ansible: log was empty
- python39Packages.ansible-kernel: log was empty
- python39Packages.ansible-lint: log was empty
- python39Packages.ansible-runner: log was empty
- python39Packages.apprise: log was empty
- python39Packages.cassandra-driver: log was empty
- python39Packages.certbot-dns-rfc2136: log was empty
- python39Packages.exchangelib: log was empty
- python39Packages.flask-appbuilder: log was empty
- python39Packages.flask-socketio: log was empty
- python39Packages.hypothesis-auto: log was empty
- python39Packages.impacket: log was empty
- python39Packages.kazoo: log was empty
- python39Packages.localzone: log was empty
- python39Packages.lsassy: log was empty
- python39Packages.pytest-ansible: log was empty
- python39Packages.python-engineio: log was empty
- python39Packages.python-engineio_3: log was empty
- python39Packages.python-etcd: log was empty
- python39Packages.python-socketio: log was empty
- python39Packages.python-socketio_4: log was empty
- python39Packages.salmon-mail: log was empty
- python39Packages.simplisafe-python: log was empty
- python39Packages.sopel: log was empty
- python39Packages.spacy: log was empty
- python39Packages.thinc: log was empty
- zk-shell: log was empty

96 packages built:

- afew
- ansible (ansible_2_10)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_8
- ansible_2_9 (python38Packages.ansible)
- apprise (python38Packages.apprise)
- buku
- calibre
- certbot-full
- check-esxi-hardware
- dd-agent
- dkimpy (python38Packages.dkimpy)
- dnsrecon
- dnstwist
- dnsviz
- dyndnsc
- electron-cash
- electrum-ltc
- enum4linux-ng
- errbot
- fierce
- gdbgui
- kargo
- lexicon
- linkchecker
- mailman
- ntfy
- nxdomain
- onionshare
- onionshare-gui
- powerdns-admin
- python38Packages.FormEncode
- python38Packages.aioambient
- python38Packages.aioeventlet
- python38Packages.authheaders
- python38Packages.certbot-dns-rfc2136
- python38Packages.dns (python38Packages.dnspython)
- python38Packages.dnspython_1
- python38Packages.email_validator
- python38Packages.eventlet
- python38Packages.flask-admin
- python38Packages.flask-mongoengine
- python38Packages.flask-socketio
- python38Packages.hypothesis-auto
- python38Packages.ihatemoney
- python38Packages.impacket
- python38Packages.ldapdomaindump
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python38Packages.mcstatus
- python38Packages.mysql-connector
- python38Packages.pydantic
- python38Packages.pytest-ansible
- python38Packages.python-engineio
- python38Packages.python-engineio_3
- python38Packages.python-etcd
- python38Packages.python-socketio
- python38Packages.python-socketio_4
- python38Packages.pywbem
- python38Packages.simplisafe-python
- python38Packages.sleekxmpp
- python38Packages.sopel
- python38Packages.sqlobject
- python38Packages.srvlookup
- python38Packages.stups-cli-support
- python38Packages.stups-fullstop
- python38Packages.stups-pierone
- python38Packages.stups-zign
- python39Packages.FormEncode
- python39Packages.aioeventlet
- python39Packages.authheaders
- python39Packages.dkimpy
- python39Packages.dns (python39Packages.dnspython)
- python39Packages.dnspython_1
- python39Packages.email_validator
- python39Packages.eventlet
- python39Packages.flask-admin
- python39Packages.flask-mongoengine
- python39Packages.ihatemoney
- python39Packages.ldapdomaindump
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.mcstatus
- python39Packages.mysql-connector
- python39Packages.pydantic
- python39Packages.pywbem
- python39Packages.sleekxmpp
- python39Packages.sqlobject
- python39Packages.srvlookup
- python39Packages.stups-cli-support
- python39Packages.stups-fullstop
- python39Packages.stups-pierone
- python39Packages.stups-zign
- snallygaster
- styx
- vpn-slice
