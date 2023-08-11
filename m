From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix macdeployqt would not find qmlimportscanner
Date: Fri, 11 Aug 2023 02:02:39 +0000
Message-ID: <248149.r1572921417@nixpkgs.nixlore.dev>
In-Reply-To: <248149@nixpkgs.nixlore.dev>
References: <248149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248149#pullrequestreview-1572921417
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall I'm happy with the changes, as it is isolated within `macdeployqt` and should not breaking existing usecases.
