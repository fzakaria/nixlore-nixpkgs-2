From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 15:44:38 +0000
Message-ID: <149487.c991688636@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991688636
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build emits this, dunno if that's relevant.
```
Generate ttl data for './SurgeXT.so', basename: 'SurgeXT'
SurgeXT LV2
  - Version      : 0.99.git-no-branch.git-no-commit with JUCE 60102
  - Build Info   : 1980-01-01 00:00:00 using GNU-10.3.0
Surge Error [Unable to set up User Directory]
Permission denied: '/homeless-shelter/.Surge XT'
  - Data         : "/usr/share/Surge XT/"
  - User Data    : "/homeless-shelter/.Surge XT"
Writing manifest.ttl... done!
Writing SurgeXT.ttl... done!
Writing presets.ttl...
Saving preset 1/2... done!
surge-xt: Relocating LV2 component
[100%] Built target surge-xt_LV2
```
