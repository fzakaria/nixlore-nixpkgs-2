From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse-rest-password-provider: init at unstable-2020-08-02, matrix-synapse-ldap3, matrix-synapse-pam: Add metadata
Date: Sun, 24 Jan 2021 01:48:46 +0000
Message-ID: <110004.c766273835@nixpkgs.nixlore.dev>
In-Reply-To: <110004@nixpkgs.nixlore.dev>
References: <110004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110004#issuecomment-766273835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldap3 is missing a lib in inputs. Please check the others, too if they eval at all.
