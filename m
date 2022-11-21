From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-pve-exporter: Use LoadCredentials to make configFiles readable to DynamicUser
Date: Mon, 21 Nov 2022 18:01:00 +0000
Message-ID: <202087.r1188722053@nixpkgs.nixlore.dev>
In-Reply-To: <202087@nixpkgs.nixlore.dev>
References: <202087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202087#pullrequestreview-1188722053
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch, I didn't have the complete picture of how the exporter system worked then, so I missed this detail. Other than this minor suggestion, LGTM.
