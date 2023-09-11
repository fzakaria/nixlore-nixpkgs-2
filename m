From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Mon, 11 Sep 2023 04:19:44 +0000
Message-ID: <254497.c1713137914@nixpkgs.nixlore.dev>
In-Reply-To: <254497@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#issuecomment-1713137914
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move the finalattrs changes to a separate PR. The rebuild count for 1.21 should be low so we can send both of these changes to master.
