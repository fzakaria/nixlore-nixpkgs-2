From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs: use -no-hardlinks for reproducible squashfs images
Date: Fri, 26 Feb 2021 11:06:13 +0000
Message-ID: <114454.c786579170@nixpkgs.nixlore.dev>
In-Reply-To: <114454@nixpkgs.nixlore.dev>
References: <114454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114454#issuecomment-786579170
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114454` at 9b8bfaba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spotifywm

  12 packages built:

- appimagekit <https://gist.github.com/2fb60db492885c4ef674dd6ff36f881b>
- diffoscope <https://gist.github.com/654c11f2318edc190e187b325756c4bd>
- distrobuilder <https://gist.github.com/1d127142b1a3d8b0ecdb841f1381cc24>
- lxd <https://gist.github.com/767acbfc532a509c6880020297800277>
- python37Packages.binwalk <https://gist.github.com/28bd59b1faa45440d25405ffa204e4cd>
- python37Packages.binwalk-full <https://gist.github.com/287fd0b2d7e8a3afee44892639444101>
- python38Packages.binwalk <https://gist.github.com/46e2835aa4602eb6db69a303b2b1f5d2>
- python38Packages.binwalk-full <https://gist.github.com/5ed6f03bc810319481850ffea571fee4>
- python39Packages.binwalk <https://gist.github.com/2dab7973e4abe34e69047ad345a8f41e>
- python39Packages.binwalk-full <https://gist.github.com/131b3d70f01db08abe800a8330660d29>
- singularity <https://gist.github.com/b6b25bab00b0df1d722de4a4d9f9a0d7>
- squashfsTools <https://gist.github.com/61ad0f93e3efa4f7bcd1ba6725fda402>

--------

Result of `nixpkgs-review pr 114454` at 9b8bfaba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- radicle-upstream <https://gist.github.com/201a5253fb179d5a8ba5622fd0bd462f>
- runwayml <https://gist.github.com/d57bb1340df86dc1789233760af088f9>
- singularity <https://gist.github.com/91b873abda51e9f2cf8c734e846b62a1>
- soulseekqt <https://gist.github.com/53215951f8307622616b7e39185faa63>
- spotify <https://gist.github.com/81cf0bdaba7733916ffeb13983f966bd>
- spotify-unwrapped <https://gist.github.com/1496d8095b0f28bb81f8a668d1de3a08>
- spotifywm <https://gist.github.com/77b2b713dc9ddbb80ee59c5e12eaba59>
- ssb-patchwork <https://gist.github.com/d63a1bd7796ecdc3c4a59fd21fe09ed4>
- standardnotes <https://gist.github.com/369301a36ccc95e4abc98467cc1926ad>
- station <https://gist.github.com/a26b8a75eaa3190af99cd5e188db72e6>
- timeular <https://gist.github.com/4f13a4dee4e7da110c98fa66cc58b2e7>
- todoist-electron <https://gist.github.com/e807279888af4bdd938ae4984d63a1b0>
- trezor-suite <https://gist.github.com/9a725946a78b89af9f17b1375fb40861>
- tusk <https://gist.github.com/e15ac13dcbc6643203b38c7f6c5671e9>
- unityhub <https://gist.github.com/0490d9390b53b5ddcb3e6ac3d8fa43f9>
- wootility <https://gist.github.com/c0414899884c9523bf10aeb7af9b88bd>
- zettlr <https://gist.github.com/7f00e4dcf56e4da3de1146b3c4a61f48>
- zulip <https://gist.github.com/0876de50bd88b69ba98ea2028337126d>

  38 packages built:

- Sylk
- _1password-gui <https://gist.github.com/affd2aa61c26774479e070d8b231f454>
- appimage-run
- appimagekit <https://gist.github.com/4859f6bd04cc9592b1f9fc0e8e0b896f>
- apple-music-electron
- authy <https://gist.github.com/03f76ca276ff70d387c0f6ed1b95d9cd>
- chrysalis
- deltachat-electron
- devdocs-desktop
- diffoscope <https://gist.github.com/7c75c122fa85a4c0124782da38120fab>
- distrobuilder <https://gist.github.com/6abfa7c6e9d0b0ddd06c9874601cccdc>
- electronplayer
- irccloud
- jitsi-meet-electron <https://gist.github.com/a035b84338379137012c414ebe6e3430>
- joplin-desktop
- keeweb
- ledger-live-desktop
- lens
- lunar-client
- lxd <https://gist.github.com/3455cada208f9bce07c7ffdb8265357c>
- marktext
- minetime
- molotov
- mycrypto
- notable
- nuclear
- p3x-onenote
- pcloud <https://gist.github.com/c37b046bd8929c6370a0ea8966b7bd04>
- plexamp
- python37Packages.binwalk <https://gist.github.com/50af379320814ff89bf355df6802c9d1>
- python37Packages.binwalk-full <https://gist.github.com/f0d1552589ecea4e526c9ad37e4650f2>
- python38Packages.binwalk <https://gist.github.com/fe0360bf85d8f1f931dd6ad2684725bf>
- python38Packages.binwalk-full <https://gist.github.com/db913c6abcee0f7288ccf94c1989be87>
- python39Packages.binwalk <https://gist.github.com/af0b201f0f5e77d56255a08d21c6d109>
- python39Packages.binwalk-full <https://gist.github.com/b24b4ff1f1990ef7732660144ac3de73>
- rambox-pro
- ripcord <https://gist.github.com/37f6a205226f2d980bb162f6433b9005>
- squashfsTools <https://gist.github.com/b5f3bbcf6c2565bae4897406e1991dfa>
