From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pytest-xprocess: 0.17.0 -> 0.17.1
Date: Tue, 09 Mar 2021 13:18:13 +0000
Message-ID: <115521.c793886849@nixpkgs.nixlore.dev>
In-Reply-To: <115521@nixpkgs.nixlore.dev>
References: <115521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115521#issuecomment-793886849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already fixed Werkzeug in staging. https://github.com/NixOS/nixpkgs/commit/babb021209f96981e27267e49bd4bf9e9288f7bd#diff-7c765cc9768cdae049f8712b4ef719bc94ec8ec2e8df2dd50ddf14c6acd4e580

Does this replace the linked commit? If so we should remove the overwrite. Not sure what the best way here will be.
