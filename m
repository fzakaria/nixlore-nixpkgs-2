From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorlog: 4.8.0 -> 5.0.1
Date: Tue, 13 Apr 2021 16:52:47 +0000
Message-ID: <119344.c818889221@nixpkgs.nixlore.dev>
In-Reply-To: <119344@nixpkgs.nixlore.dev>
References: <119344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119344#issuecomment-818889221
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apache-airflow and cot are broken due to unrelated dependencies (croniter and pyvmomi->six, respectively)
