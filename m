From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: 2.4.1 -> 2.4.2
Date: Sat, 26 Feb 2022 15:00:05 +0000
Message-ID: <161033.r894413818@nixpkgs.nixlore.dev>
In-Reply-To: <161033@nixpkgs.nixlore.dev>
References: <161033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161033#pullrequestreview-894413818
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Carla builds and runs fine. CI seems to have errored out on an unrelated Python-Qt issue, and the zrythm issue is unrelated to Carla (seems broken due to upgrade of rtmidi, should be fixed by #157299)

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
