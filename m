From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.resolvelib: 0.5.5 -> 1.0.1
Date: Thu, 04 Apr 2024 08:04:51 +0000
Message-ID: <253239.c2036465720@nixpkgs.nixlore.dev>
In-Reply-To: <253239@nixpkgs.nixlore.dev>
References: <253239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253239#issuecomment-2036465720
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium Are you still interested in this? 

Ansible_2_13 has already been dropped and Ansible_2_14 will be EOL in a month (https://docs.ansible.com/ansible/latest/reference_appendices/release_and_maintenance.html) so we probably don't want to have that in 24.05 anyways.

So maybe we can finally get rid of this 3 year old resolvelib in nixpkgs? :)
