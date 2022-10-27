From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fheroes2: 0.9.20 -> fheroes2-android
Date: Thu, 27 Oct 2022 07:53:22 +0000
Message-ID: <198000.c1293133569@nixpkgs.nixlore.dev>
In-Reply-To: <198000@nixpkgs.nixlore.dev>
References: <198000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198000#issuecomment-1293133569
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we want to fix the update script (e.g use gitUpdater) and ignore some tags like https://github.com/ihhub/fheroes2/blob/1a44dba/.github/workflows/android.yml#L53 :thinking: /cc @trofi
