From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_o?= =?utf-8?q?n_NixOS_21.05?=
Date: Fri, 10 Dec 2021 15:00:48 +0000
Message-ID: <130347.c991043564@nixpkgs.nixlore.dev>
In-Reply-To: <130347@nixpkgs.nixlore.dev>
References: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347#issuecomment-991043564
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still is a problem, overriding sqlite should not be necessary. I don’t know if adding the build flag to sqlite globally is a reasonable fix.
