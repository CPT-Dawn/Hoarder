# Changelog

Every notable change to Hoarder. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses
[Semantic Versioning](https://semver.org/).

## [1.0.9](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.9) - 2027-01-01

### Fixes

- **deps:** Update zbus for RUSTSEC-2026-0752 (#124) ([b87e388](https://github.com/CPT-Dawn/Hoarder/commit/b87e388b91416551ef8ad60ebcb418069414d328))
- Push release commits that GitHub accepts (#130) ([139b9de](https://github.com/CPT-Dawn/Hoarder/commit/139b9de5e515873c6d9da92262b20f5d5fe9d87d))

### Documentation

- **agents:** The coders here are agents, and it shows (#129) ([cda4839](https://github.com/CPT-Dawn/Hoarder/commit/cda4839de0c78c5d0cb2668decd7ab1579c9bab2))

### Build and CI

- Check main daily and harden the automation (#125) ([161d566](https://github.com/CPT-Dawn/Hoarder/commit/161d5665b68ebcfafeae94c3020ce68fa2d879bf))
- Release security fixes by themselves (#126) ([3b1f76a](https://github.com/CPT-Dawn/Hoarder/commit/3b1f76af85d61166d814d7427fa7eb7efec4d81f))
- Stop handing every job the master key (#131) ([052920b](https://github.com/CPT-Dawn/Hoarder/commit/052920b9a3257d0f27d5c6021e2aac237a668af9))
- **scorecard:** Stop nagging a team of one about teamwork (#134) ([a99fdd8](https://github.com/CPT-Dawn/Hoarder/commit/a99fdd8734ff0d8c7c6e6fdc4e373bdabe352ac1))
- Release by itself every week, majors ask first ([606ceb7](https://github.com/CPT-Dawn/Hoarder/commit/606ceb7d1e2f947cbb30560462413b06abcc6a1c))
- Catch a release config that can't release ([d66b636](https://github.com/CPT-Dawn/Hoarder/commit/d66b636c7fb6870108d3107b25d50bf1a74db723))
- Take the shared release scripts every repo runs ([c1a058f](https://github.com/CPT-Dawn/Hoarder/commit/c1a058f0a90b6bbdf517b4e0da55ff9773daf1b6))
- Take the final shared release scripts ([f015226](https://github.com/CPT-Dawn/Hoarder/commit/f0152264e29212cfdc6ed7f03f6543fd085bf808))
- Take the shared release scripts after their review ([8893759](https://github.com/CPT-Dawn/Hoarder/commit/8893759ccae10439900278e196fb2f9934bce11b))
- Rehearse releases when deny.yml changes ([a9fde9f](https://github.com/CPT-Dawn/Hoarder/commit/a9fde9f113cfe6dd57bf6c982cfc86f4a79b27b8))
- Take the release scripts that never guess ([1eb4c15](https://github.com/CPT-Dawn/Hoarder/commit/1eb4c15310cca59ff5b9248113b4b10cabe0966c))

### Chores

- **deps:** Refresh the lock file and hoard newer crates (#127) ([30ac82a](https://github.com/CPT-Dawn/Hoarder/commit/30ac82a9bb4d807c4b8ca1046ed54e68679728a2))

## [1.0.8](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.8) - 2027-01-01

### Fixes

- **deps:** Update zbus, zgvariant for RUSTSEC-2026-0751, RUSTSEC-2026-0752 ([da0e8d4](https://github.com/CPT-Dawn/Hoarder/commit/da0e8d498001081b62be90642963a16ec01792f3))

## [1.0.7](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.7) - 2026-12-31

### Fixes

- **ci:** Let AUR adoption finish before moving in (#121) ([e3e6ab4](https://github.com/CPT-Dawn/Hoarder/commit/e3e6ab4158414d7a39a9385aae8e00baec4b1b4d))
- **deps:** Update zbus for RUSTSEC-2026-0740 (#122) ([2e47f6d](https://github.com/CPT-Dawn/Hoarder/commit/2e47f6de2a347e708b11e5fecb2d267e918def4e))

## [1.0.6](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.6) - 2026-12-27

### Fixes

- **deps:** Update zbus to 6.9.0 for RUSTSEC-2026-0724 (#117) ([e16a754](https://github.com/CPT-Dawn/Hoarder/commit/e16a7548a23b9362867a7a35fbf72245cedb952e))

### Chores

- **deps:** Bump the cargo group with 2 updates (#115) ([10eae78](https://github.com/CPT-Dawn/Hoarder/commit/10eae78e68a40df575f567c679366bc13a0c7b87))
- **deps:** Bump github/codeql-action/upload-sarif (#116) ([ab275fe](https://github.com/CPT-Dawn/Hoarder/commit/ab275fe7b4bb5a7c65ce50b77d0e0784b3540f77))

## [1.0.5](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.5) - 2026-12-17

### Features

- **ci:** AUR packages publish themselves, no hands needed ([79bf941](https://github.com/CPT-Dawn/Hoarder/commit/79bf941c3ec18c439d8840702bad322549f87357))

### Fixes

- **deps:** Serde_json stops trusting raw values ([65ab259](https://github.com/CPT-Dawn/Hoarder/commit/65ab25940d17a119f6ea2285d9d748e25f9c114d))
- **deps:** Age 0.13 trades in the dalek with the AVX-512 bug ([fcc3f5b](https://github.com/CPT-Dawn/Hoarder/commit/fcc3f5b3fc01986a5bb57659032d4bbe0fcff7d0))
- **deps:** Pin-project-lite leaves the yanked list ([f68bf32](https://github.com/CPT-Dawn/Hoarder/commit/f68bf323746bd21f59afbd3585e40e52f1591b64))
- **aur:** Hoarder-git sheds its 0.1.0 placeholder pkgver ([a7b88a3](https://github.com/CPT-Dawn/Hoarder/commit/a7b88a302749a0701939eab8b24529110b248c8c))
- **ci:** See past list-repos' indent, skip pre-releases ([3991879](https://github.com/CPT-Dawn/Hoarder/commit/3991879cb84d73b745979cfd79ac8a455cd60ec2))
- **ci:** Aur-publish only ever moves forward ([4036073](https://github.com/CPT-Dawn/Hoarder/commit/4036073e3f56e6069fc6de5d52cae23c770423b3))
- **deps:** Patch p521 before it leaks a key ([2c08825](https://github.com/CPT-Dawn/Hoarder/commit/2c08825e2426db949534fbbf170ba0b366726886))

### Documentation

- Rebuild the README as a landing page, reference moves to docs/ ([e590219](https://github.com/CPT-Dawn/Hoarder/commit/e590219688b17a3f4bc2d1a80296cf6a570351af))
- **readme:** Pull the screenshots above the fold ([01d6fd4](https://github.com/CPT-Dawn/Hoarder/commit/01d6fd4345eaed35b5f8ceac87511e7004a2215f))
- **agents:** Wire up the skills and the factory ([804cdc7](https://github.com/CPT-Dawn/Hoarder/commit/804cdc7bbf15b530bdd9f42021a4d0c14524bfc1))
- **release:** AUR hoarder takes the Karakeep merge-request route ([fa712cd](https://github.com/CPT-Dawn/Hoarder/commit/fa712cda6485ba10fa60aa6e798439cd32c23c27))

### Build and CI

- Hire Dependabot, audit daily, time-box jobs ([ecc8f7e](https://github.com/CPT-Dawn/Hoarder/commit/ecc8f7e3ad7c5b588123d9818fa08bb66cfeb6cd))
- Pin actions to SHAs, let Dependabot merge patches ([4ee83c7](https://github.com/CPT-Dawn/Hoarder/commit/4ee83c7f43a95bf729307545f4940fcd7369d0af))
- Add OpenSSF Scorecard to grade our own homework ([e3431d9](https://github.com/CPT-Dawn/Hoarder/commit/e3431d94b898f6130093c13f41af3756561febe8))
- **release:** Attest build provenance for release tarballs ([a836766](https://github.com/CPT-Dawn/Hoarder/commit/a8367665046baa191cf2c4bafd600ce5949d7b61))
- Let green minor updates merge themselves ([4591f88](https://github.com/CPT-Dawn/Hoarder/commit/4591f883bfe4c44158d3e4554e947741bbeae91b))

### Chores

- **github:** Add a sponsor button, no pressure ([ca1f397](https://github.com/CPT-Dawn/Hoarder/commit/ca1f397d7f358a40d046ef357ca57a7a2c5e41aa))
- **deps:** Bump rusqlite from 0.41.1 to 0.43.0 (#111) ([0e50b91](https://github.com/CPT-Dawn/Hoarder/commit/0e50b91010a54b03e2f1b8c4a5b4035eca1c91ee))
- **deps:** Bump the cargo group with 10 updates (#109) ([bc7ee8d](https://github.com/CPT-Dawn/Hoarder/commit/bc7ee8d37f1288adec912fa438108485187a11c5))
- **deps:** Bump actions/upload-artifact from 4 to 7 (#108) ([2fec727](https://github.com/CPT-Dawn/Hoarder/commit/2fec727bae02f47f3335c8f797f7eac14d735d03))
- **deps:** Bump actions/download-artifact from 4 to 8 (#107) ([3338d44](https://github.com/CPT-Dawn/Hoarder/commit/3338d444efd9d96adf537bb7ba2d73c9a0f4177f))
- **deps:** Bump actions/checkout from 5 to 7 (#106) ([9887511](https://github.com/CPT-Dawn/Hoarder/commit/9887511b81ccf315d911ac40c9e27316bfb9aee9))
- **deps:** Bump jiff from 0.2.39 to 1.1.0 (#110) ([9e46f59](https://github.com/CPT-Dawn/Hoarder/commit/9e46f590af7f2a0024f977505f15e3bf05c6367a))
- **deps:** Bump zbus (#112) ([67483b5](https://github.com/CPT-Dawn/Hoarder/commit/67483b58115cdb682f03cd5bde32ad7b5b3f9cd2))
- **deps:** Bump rusqlite from 0.43.0 to 0.44.0 (#114) ([e3c262f](https://github.com/CPT-Dawn/Hoarder/commit/e3c262f50272c24492ccbd9f070f656f41701586))
- **deps:** Bump zbus from 6.5.0 to 6.6.0 in the cargo group (#113) ([0cc9503](https://github.com/CPT-Dawn/Hoarder/commit/0cc9503ffd440bd640b765235aef3e841c419571))

## [1.0.4](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.4) - 2026-11-16

### Features

- **picker:** Hold keys to repeat, keep pinned Clips on top ([db33851](https://github.com/CPT-Dawn/Hoarder/commit/db33851f481c99e9bbafe578819620bd2108d9b7))

## [1.0.3](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.3) - 2026-11-09

### Fixes

- **daemon:** Stop Takeover from stomping on a fresh Ctrl+C ([6900d84](https://github.com/CPT-Dawn/Hoarder/commit/6900d84434f7ab62567e6fa7f83aba9c710e6b38))

### Tests

- **ipc:** Stop next() from eating events it wasn't waiting for ([35600f2](https://github.com/CPT-Dawn/Hoarder/commit/35600f2b9643ce7a2290297426e6bae1d96ba4b0))

## [1.0.2](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.2) - 2026-11-09

### Fixes

- **capture:** Read the cursor at the size it was copied, not resized ([a352407](https://github.com/CPT-Dawn/Hoarder/commit/a352407fc982d94b0f18c9c42604d770c251b623))
- **config:** Write through a symlinked config instead of over it ([532a722](https://github.com/CPT-Dawn/Hoarder/commit/532a722124f87736d3312087c0028ebb5728892b))
- **ipc:** Blame the bad field, not the op that carried it ([9dde62e](https://github.com/CPT-Dawn/Hoarder/commit/9dde62ecac6f7c8ab08943f84a251936d99c704d))
- **encode:** Let libwebp say no without taking the process with it ([2c1d1d2](https://github.com/CPT-Dawn/Hoarder/commit/2c1d1d2acaadfb938234706a57f28a347c7d47dc))
- **config:** Nan is not a colour, however you spell it ([dc1a87f](https://github.com/CPT-Dawn/Hoarder/commit/dc1a87f3d17916c8d4e8ada1f7a7d251e93ce427))
- **setup:** /etc/sway/config.d is not where Hoarder left your binds ([060c054](https://github.com/CPT-Dawn/Hoarder/commit/060c0544e76ead85bb1b47bf60127bbe9f3d650f))
- **store:** Let one bad row or lost blob walk the plank, not the History ([30febb2](https://github.com/CPT-Dawn/Hoarder/commit/30febb2482622f2aa02ad9c52d83d1a46cffc8af))
- **shot:** Say when the last Region is off-screen, not 'zero width' ([73a755c](https://github.com/CPT-Dawn/Hoarder/commit/73a755c971050cb145d755121843a1a13abbbb6e))
- **select:** Keep Refine selections and clicks from collapsing to nothing ([cb454b1](https://github.com/CPT-Dawn/Hoarder/commit/cb454b11bbb9c5c8df569019bb038e25bbfbc493))
- **daemon:** Let the last alias of a clipboard buffer wipe it ([3120769](https://github.com/CPT-Dawn/Hoarder/commit/312076951ce4a5cc1881eb7a189b8550b0b2a127))
- **clipboard:** Make wl-copy stop eating typos as text, flags and all ([d8d7e78](https://github.com/CPT-Dawn/Hoarder/commit/d8d7e78fa74ee07528474eb2a1b2fb151edb7494))
- **config:** Make live reload follow symlinks, and survive a rm -rf of the dir ([7e5274b](https://github.com/CPT-Dawn/Hoarder/commit/7e5274b2ee1e7d3119c3668a6c0b3d1031df5b7c))
- **picker:** Quick-restore by physical digit key, not by shifted keysym ([1d29b5b](https://github.com/CPT-Dawn/Hoarder/commit/1d29b5bcbb52c76b94be1fa2100e9f57e5842541))

### Documentation

- **readme:** Give Hoarder the storefront it deserves ([ea8ac6c](https://github.com/CPT-Dawn/Hoarder/commit/ea8ac6c1015ffd9ffbd467de2555f5d0e13998d5))
- **claude:** Write down the commands that actually work here ([95b4c8f](https://github.com/CPT-Dawn/Hoarder/commit/95b4c8f52c9a52a73905e02ae957bbb2da651da1))

### Tests

- **e2e:** Refuse to grade Hoarder with Hoarder's own wl-copy ([f7bb95b](https://github.com/CPT-Dawn/Hoarder/commit/f7bb95b87f19350175127e3aefa74f6cd69e7ea1))

## [1.0.1](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.1) - 2026-11-08

### Fixes

- **overlay:** Dim at once so Print visibly does something ([afb462e](https://github.com/CPT-Dawn/Hoarder/commit/afb462ebea99edd362869d09e3d47972b6008dea))
- **capture:** Stop waiting on Hyprland's cursor until the mouse moves ([824a417](https://github.com/CPT-Dawn/Hoarder/commit/824a417e557a1bb9347b13a2577faec0852e9660))
- **capture:** Don't wait on cursor constraints Hyprland never sends ([a476156](https://github.com/CPT-Dawn/Hoarder/commit/a4761566ec955ed34a17a75a33490871303517c7))

### Documentation

- **release:** The hoarder AUR name had a past life ([75222f6](https://github.com/CPT-Dawn/Hoarder/commit/75222f6988600df1adf3fd9f1fecf079a27f5d0a))
- V1.0 is the whole hoard; maintenance mode from here ([3a3e489](https://github.com/CPT-Dawn/Hoarder/commit/3a3e4895c696454f8f6766477b4e6732d57ffc08))
- **readme:** Drop the noanim advice, the cursor was the culprit ([69df40c](https://github.com/CPT-Dawn/Hoarder/commit/69df40c0c6b5cfeeda0c331bd60b27fc7ba92e02))

### Chores

- **packaging:** Sign the PKGBUILDs with the public inbox ([246996a](https://github.com/CPT-Dawn/Hoarder/commit/246996af61a64118206f5bcb7fae4596d4c3ae90))

## [1.0.0](https://github.com/CPT-Dawn/Hoarder/releases/tag/v1.0.0) - 2026-11-08

### Features

- **e2e:** Headless Sway harness that paints by numbers ([6fa0052](https://github.com/CPT-Dawn/Hoarder/commit/6fa0052912cdd85d2b3a7d470551d8f99c51b204))
- **e2e:** Helper client hoards a Selection, then ghosts on cue ([09259f6](https://github.com/CPT-Dawn/Hoarder/commit/09259f6afe3a6b56ed7dd2a1b0b3fd5726b1e382))
- **e2e:** Poke the desktop with a virtual finger and keyboard ([a6a3630](https://github.com/CPT-Dawn/Hoarder/commit/a6a3630492910cca2b676e57867b15cd5d3f259e))
- **shot:** Freeze every output and spit All Outputs out as PNG ([0d63450](https://github.com/CPT-Dawn/Hoarder/commit/0d63450b2f96b739414f6a62e9ce1e0aa57369f2))
- **shot:** Stand rotated and flipped outputs upright, pixel for pixel ([5bc31fb](https://github.com/CPT-Dawn/Hoarder/commit/5bc31fbeb3a22dfe8cfe323391a50b8bfc4725b3))
- **clipboard:** Copy and paste that speak fluent wl-clipboard ([a918bfa](https://github.com/CPT-Dawn/Hoarder/commit/a918bfa594ecfb41936c70dd1531fc8492db79d0))
- **shot:** Captures land on the clipboard and outlive the shot ([c408b5a](https://github.com/CPT-Dawn/Hoarder/commit/c408b5add7551e4a29e8a681807b95855c74e4b4))
- **config:** A config that remembers your comments and your screenshots ([a0a392c](https://github.com/CPT-Dawn/Hoarder/commit/a0a392c826c45a69b5206540fc2b53a39f995a8e))
- **overlay:** Drag a Region out of the frozen screen ([51d3cbc](https://github.com/CPT-Dawn/Hoarder/commit/51d3cbc5189b810f37e26542e9f7ed9323c5ad6d))
- **overlay:** O, A, Enter, Space, arrows and Refine join the party ([440ec89](https://github.com/CPT-Dawn/Hoarder/commit/440ec892935da1b52ddefa32698843f3d77699b8))
- **shot:** Save in png, webp, jpeg, avif or qoi, your pick ([4661ef7](https://github.com/CPT-Dawn/Hoarder/commit/4661ef742b021d0677c34e02c0f94415eeb8dd5d))
- **save:** Encode the file on a worker so the clipboard never queues ([9175d78](https://github.com/CPT-Dawn/Hoarder/commit/9175d78a9352b450662ce3c8e6a20296e07151e9))
- **hook:** On_capture runs, reports, and never hogs the shot ([c101ccf](https://github.com/CPT-Dawn/Hoarder/commit/c101ccf10620ffc771f9c2e623ad51b913ddfe5b))
- **notify:** Screenshots now come with a thumbnail and buttons ([dc55e7a](https://github.com/CPT-Dawn/Hoarder/commit/dc55e7acafbaafa5ee18318f2bd4754c8e897922))
- **sound:** An optional click for the nostalgic shutterbug ([613ab07](https://github.com/CPT-Dawn/Hoarder/commit/613ab077fcf64a12c809483e698fa300db4c82a1))
- **flash:** Say cheese, briefly, and only after the freeze ([6ee0343](https://github.com/CPT-Dawn/Hoarder/commit/6ee03439d838d6a958ccd19a2847509c58463a51))
- **config:** [theme] gets a name and overrides, TOML stops arguing ([9249ea3](https://github.com/CPT-Dawn/Hoarder/commit/9249ea34e5e1e9fcfb8ebfb701fe202ccf72c95b))
- **theme:** The Overlay dresses like Zenith, on its own terms ([43587a1](https://github.com/CPT-Dawn/Hoarder/commit/43587a1e4330484f2174564f153d8bec442234fd))
- **daemon:** Copies outlive their apps, the Daemon stays polite ([2606a16](https://github.com/CPT-Dawn/Hoarder/commit/2606a16a0a5a48a2771d4e1399d15899fc59c958))
- **shot:** --live selects over the real desktop, then ducks out of frame ([a367d33](https://github.com/CPT-Dawn/Hoarder/commit/a367d33d61c7663f4a7e8d05ea33e9a5318efc70))
- **shot:** --delay counts down on a ring, then freezes at zero ([35b5b85](https://github.com/CPT-Dawn/Hoarder/commit/35b5b85a8afaf6381649f349e2d4e4c3c81200f0))
- **capture:** Ask each output if it speaks HDR before badging it ([4b11b55](https://github.com/CPT-Dawn/Hoarder/commit/4b11b55d985a8bd558ab24cba4823827ba4b4f05))
- **shot:** Mixed-scale and depth policies, upscale, clamp or split ([31b5789](https://github.com/CPT-Dawn/Hoarder/commit/31b5789e6f6a9a05e2f2c9a4423908d0c4e99743))
- **overlay:** Click a window, get exactly the window ([3b9b5a1](https://github.com/CPT-Dawn/Hoarder/commit/3b9b5a19784d6033f9a197b1c89fa27e46e0e417))
- **overlay:** Hover tints the window, W digs down the stack ([a1e4e4e](https://github.com/CPT-Dawn/Hoarder/commit/a1e4e4ef578fde4011290ba9b4b68a71e7a12776))
- **setup:** Keybindings in their own file, main config untouched ([a6fb49d](https://github.com/CPT-Dawn/Hoarder/commit/a6fb49d85e69c55ccdfa59cc1d5e68cf2a38020d))
- **doctor:** A house call for compositor, service and clipboard rivals ([0995075](https://github.com/CPT-Dawn/Hoarder/commit/0995075074bb8ba4f1de5be19fdb89ece3aada36))
- **cli:** Bare hoarder says hi and offers to start the Daemon ([7a21d57](https://github.com/CPT-Dawn/Hoarder/commit/7a21d57c534765c6fd996dd0825791c63a3c7f0e))
- **capture:** Freeze the cursor in its own little session ([cc0ba0d](https://github.com/CPT-Dawn/Hoarder/commit/cc0ba0d4c2f014acbeffe1cd90ea072dc4679ac4))
- **overlay:** A Loupe, a shy hint bar and a cursor you can toggle ([cd44c93](https://github.com/CPT-Dawn/Hoarder/commit/cd44c93e0bbf7af3b611952aaf81a7b8569e71da))
- **history:** Record every Normal copy as a Clip, dedup included ([58be391](https://github.com/CPT-Dawn/Hoarder/commit/58be391483e1d2c8db909cbe355ca14c4358fcfa))
- **history:** Restore, get, delete, blobs and a 0700 hoard ([7f8e4df](https://github.com/CPT-Dawn/Hoarder/commit/7f8e4df044059acc9106752dc00457affe43da3b))
- **shot:** Capture windows whole, even the shy covered ones ([4fb8824](https://github.com/CPT-Dawn/Hoarder/commit/4fb8824b20fd6f51aa5b19c94bbeb063b3a81d6f))
- **wayland:** Ask Hyprland which toplevel lives at which address ([e788c35](https://github.com/CPT-Dawn/Hoarder/commit/e788c35a45525d76930ddf5f3695f49c65cc242b))
- **ipc:** Copy and Captures move in with the Daemon, no fork left behind ([ae92d84](https://github.com/CPT-Dawn/Hoarder/commit/ae92d840594b0c42bafb6e6539eb15b678eae1c8))
- **compat:** Answer to wl-copy and wl-paste, accent included ([b368a61](https://github.com/CPT-Dawn/Hoarder/commit/b368a61b3a4b93495a27b6abc084cf1bc910aebd))
- **paste:** --watch tunes in to the Daemon instead of its own radio ([4374f62](https://github.com/CPT-Dawn/Hoarder/commit/4374f62592b063a57f52f4de480e5f1470bc67ee))
- **store:** Evict the oldest unpinned, spare the pinned favourites ([5fbc5f1](https://github.com/CPT-Dawn/Hoarder/commit/5fbc5f19a7845dbf1938e05229ed4210e372ba03))
- **daemon:** Pins, history clear, pause and resume for shy moments ([a77b0fb](https://github.com/CPT-Dawn/Hoarder/commit/a77b0fb0596e547b4ac1ae9ad58a139104ad353d))
- **pick:** Hoarder pick, a colour picker with a loupe on a leash ([7d6267c](https://github.com/CPT-Dawn/Hoarder/commit/7d6267c2e65f7e6449cf6495af8dd159de1b36ff))
- **privacy:** Sort Selections into Secret, Concealed and Normal ([1811b06](https://github.com/CPT-Dawn/Hoarder/commit/1811b063684af86ee56f1a9438531900ff882fab))
- **history:** Search op digs past the preview for long text ([76814f6](https://github.com/CPT-Dawn/Hoarder/commit/76814f6e840ee082e2220208402dc2ec39cd6a76))
- **picker:** Hoarder picker, a panel that finds what you hoarded ([a04b090](https://github.com/CPT-Dawn/Hoarder/commit/a04b090770857cd6c0132135d243630c38ee85a0))
- **ipc:** Clip events, state events and reload, all on the record ([817a9af](https://github.com/CPT-Dawn/Hoarder/commit/817a9afccfa56b9d00308d1e7c8086113d54bfc5))
- **picker:** Restore, then paste it for you (Ctrl+Shift+V for terms) ([772b147](https://github.com/CPT-Dawn/Hoarder/commit/772b14747b312a8390ca3053df7264eba949dc27))
- **store:** Seal History with age, keep search in memory only ([60566d3](https://github.com/CPT-Dawn/Hoarder/commit/60566d3dbf6f7036b6ebb9ec7d33159111790010))
- **daemon:** Keep the History key in the keyring, migrate on toggle ([8351b86](https://github.com/CPT-Dawn/Hoarder/commit/8351b8618ad14a582db10fa5d7426e4fb73a8cfe))
- **store:** Seal thumbnails and search text, merge #76 and #78 ([2b8cc0c](https://github.com/CPT-Dawn/Hoarder/commit/2b8cc0cd3d4a1073096f6f5e68d740ab08028e17))
- **picker:** Img:, txt:, file:, pin: and app: sift the hoard ([3e36618](https://github.com/CPT-Dawn/Hoarder/commit/3e366186e47ceba0e2c4e4daa7fcd496ff28a1a7))
- **picker:** Shift+Enter, Ctrl+P, Del and Ctrl+1-9 at your fingertips ([9306ce3](https://github.com/CPT-Dawn/Hoarder/commit/9306ce3acac3dca493483998a10ebaa57089b862))
- **picker:** Concealed clips wear dots until you hold Alt ([8aa7787](https://github.com/CPT-Dawn/Hoarder/commit/8aa7787a3e68d8ee1f0e15c1265522a10b0dd423))
- **picker:** A preview pane that shows the whole hoard, pixel-true ([0621ce6](https://github.com/CPT-Dawn/Hoarder/commit/0621ce6bd29790c368eac1a13284e1823a4c99da))
- **cli:** Completions, man pages and a dist kit for packagers ([d5a4741](https://github.com/CPT-Dawn/Hoarder/commit/d5a4741a4cea18b04d8224a369912c64728e4d46))
- **shot:** Output and last Targets, --confirm, and freeze=false obeyed ([5f05a85](https://github.com/CPT-Dawn/Hoarder/commit/5f05a85cb4bcc08dbb84d956c0e752693cb8e5c4))
- **config:** [**breaking**] Mixed_scale and depth move to [capture] ([7a83dee](https://github.com/CPT-Dawn/Hoarder/commit/7a83dee6172ee23d67a704d9e5ee0a5c17380f54))
- **store:** Files copied the GNOME way are files, not other ([1000768](https://github.com/CPT-Dawn/Hoarder/commit/10007688886cef1e03005fb71a03cce56306aa6c))
- **daemon:** Clipboard.on_clip runs a hook per copy, sans watcher ([5abbc7b](https://github.com/CPT-Dawn/Hoarder/commit/5abbc7b53db09f73407a9a7cd98afbba216ec6dc))
- **daemon:** Learn the focused app from Sway and Hyprland IPC too ([7496b42](https://github.com/CPT-Dawn/Hoarder/commit/7496b42b93d16c98594b43d781c4e2f305bc1460))
- **clipboard:** Copy and paste go wlr when ext data control is away ([d0e4960](https://github.com/CPT-Dawn/Hoarder/commit/d0e496089f9570be032357cd3d27a55e1355df7c))
- **overlay:** Fade in over 100 ms instead of slamming the lights off ([c8de541](https://github.com/CPT-Dawn/Hoarder/commit/c8de5411a598b37b4b72d4650064ba8cf7d8f5b7))
- **overlay:** Size the chrome by wp_fractional_scale_v1's say-so ([fe5dd31](https://github.com/CPT-Dawn/Hoarder/commit/fe5dd31a9ea76735c0d03d44bc736a985d9420c3))
- **picker:** Shift+arrows pan an image too big for the preview ([f9b6218](https://github.com/CPT-Dawn/Hoarder/commit/f9b621826e1dcce469d966fbc5a168e261ab02a8))
- **overlay:** Window labels wear their app's icon ([8e48be4](https://github.com/CPT-Dawn/Hoarder/commit/8e48be4f1a86d16906961b376af69748f21793e5))
- **overlay:** Refine grows a toolbar you can Tab through ([30fab6a](https://github.com/CPT-Dawn/Hoarder/commit/30fab6ad40b9cba8bdc4eae65350ad7bc75a3692))

### Fixes

- **config:** Let in-place saves settle before reloading ([7c98fb6](https://github.com/CPT-Dawn/Hoarder/commit/7c98fb6afd794f01378a8708441c116d4ddd961b))
- **daemon:** Stop strangling big copies with a non-blocking pipe ([6dc6910](https://github.com/CPT-Dawn/Hoarder/commit/6dc6910f44c776212d33170528f33fd49a92a01b))
- **config:** Keep the last good config when a save is caught mid-write ([95f82bb](https://github.com/CPT-Dawn/Hoarder/commit/95f82bbe0520b0a795c1105e7fc05dac41c9f7c9))
- **aur:** Keep makepkg's LTO away from the bundled C, link libgcc ([1c155ed](https://github.com/CPT-Dawn/Hoarder/commit/1c155ed302349595090fda5b7b64bfe0feb68232))
- **daemon:** Restoring over a Concealed Clip now wipes it for real ([221fdd2](https://github.com/CPT-Dawn/Hoarder/commit/221fdd2edb4cd4e1a691d17f3fc52a28832f4428))
- **setup:** Speak Lua to Hyprland and wait for the Daemon's hello ([b754a1e](https://github.com/CPT-Dawn/Hoarder/commit/b754a1e38cc5c3604ada23351405469d38949148))
- **daemon:** Keep the last good config through a half-saved file ([e3ab0d7](https://github.com/CPT-Dawn/Hoarder/commit/e3ab0d7d2e674174444f379db9ce10bcb9ac38ce))

### Performance

- **overlay:** Paint a fresh chrome buffer once, not twice ([18e639e](https://github.com/CPT-Dawn/Hoarder/commit/18e639eb3afb049a90db4f56fea03441cc94b672))
- **overlay:** Idle dimming is one pixel, stretched by the compositor ([d54dbc2](https://github.com/CPT-Dawn/Hoarder/commit/d54dbc2bb893002eec6fb1603069dfb680283f01))

### Refactoring

- **countdown:** Wear the Overlay's Options, ready for its theme ([fb3f881](https://github.com/CPT-Dawn/Hoarder/commit/fb3f88185765560316863bd7c54c25e2f1deab66))
- **chrome:** Tint follows whatever accent the theme hands it ([7cee4d9](https://github.com/CPT-Dawn/Hoarder/commit/7cee4d95eb3d7e9a7dc0b53f5fb5f04069fe62a4))
- **daemon:** Answer a ReplyTo, not a loose (client, id) pair ([d02d255](https://github.com/CPT-Dawn/Hoarder/commit/d02d255564eaa4dcba41ec8d9f9a5c141ceb23a0))
- A Clip's kind is a type, not a string with ambitions ([77bd599](https://github.com/CPT-Dawn/Hoarder/commit/77bd5995c0e2f53535bc1676f07ab02a807c2b1a))
- **config:** One write_atomic for every file we rewrite ([421b1c4](https://github.com/CPT-Dawn/Hoarder/commit/421b1c4d73297b1cf8b74f566e1b34fee16dcd4f))
- **ui:** One layer-shell bootstrap, and the flash moves in ([c207212](https://github.com/CPT-Dawn/Hoarder/commit/c207212d34c7862de7ca21a1489b7487aadb7519))
- **config:** Zenith's config.toml is read by hoarder-config ([4c1ad53](https://github.com/CPT-Dawn/Hoarder/commit/4c1ad5392932d691cef4bd32992a6605ca76c14d))
- **paste:** Sleep on the socket, not in 10 ms naps ([0bf6801](https://github.com/CPT-Dawn/Hoarder/commit/0bf6801e4c763cda201d1f4daa5e4750565fca16))

### Documentation

- Hoard research, glossary and first ADRs before any code ([4966c38](https://github.com/CPT-Dawn/Hoarder/commit/4966c385f61563d9c50664ed5d2307366c287e95))
- **adr:** Freeze the frame, not the pixels; publish the socket ([b20f7a5](https://github.com/CPT-Dawn/Hoarder/commit/b20f7a5734389eef91bf7a7b380b53357db28618))
- **adr:** Takeover, secrets tiers, DIY UI and a firm list of nopes ([a7985de](https://github.com/CPT-Dawn/Hoarder/commit/a7985de06dc787b857420068084cffaa122742b4))
- **plan:** The whole hoard, mapped from freeze to AUR ([2d2af26](https://github.com/CPT-Dawn/Hoarder/commit/2d2af2603be767c6ba85439b9f90e347f0f8fa77))
- **plan:** One seam to test them all (plus three small ones) ([a4ed708](https://github.com/CPT-Dawn/Hoarder/commit/a4ed708c18cef625c175a13263f30862a89c5f35))
- **plan:** Point milestones at the sliced tickets ([63056fd](https://github.com/CPT-Dawn/Hoarder/commit/63056fdb200e38eef6343f10bbdce18ba8906b30))
- **e2e:** Warn that Sway's 90 is everyone else's 270 ([f7ec8f0](https://github.com/CPT-Dawn/Hoarder/commit/f7ec8f0b6e2e91106e44dfefcbd3c756e394fd92))
- **testing:** How to fake a slow app and a systemd, for science ([1380ecd](https://github.com/CPT-Dawn/Hoarder/commit/1380ecd41f17ded822ca3495fb187bbd9ca0a1ec))
- **plan:** List paste and the selection event among the ops ([9c07808](https://github.com/CPT-Dawn/Hoarder/commit/9c07808b9343a17c7934e8ce8c5da9709a86291e))
- **ipc:** Write the socket contract down, and pack the crate's bags ([090e295](https://github.com/CPT-Dawn/Hoarder/commit/090e295b0c2e795dfe05549c3a8e4bc85775256e))
- **plan:** Spell out what encryption seals and what it shrugs at ([40524b3](https://github.com/CPT-Dawn/Hoarder/commit/40524b3b8e87e4cea2df5c8d8927cc927127fa96))
- **release:** The button, the checklist and the 20% rule ([3abbb68](https://github.com/CPT-Dawn/Hoarder/commit/3abbb6876147a1744b612fded9279b084ad0b510))
- **adr:** Concealed memory is locked without a single unsafe block ([35ce491](https://github.com/CPT-Dawn/Hoarder/commit/35ce491d5cada66339654d0ff4e11cab3735077b))
- Focus sources, file kinds and the Refine toolbar, written down ([43f7b9a](https://github.com/CPT-Dawn/Hoarder/commit/43f7b9a0c6888674a92adecd6c96b5623f042813))
- **setup:** Tell Lua Hyprland users where hoarder.lua goes ([722890e](https://github.com/CPT-Dawn/Hoarder/commit/722890e5cd9e8855e197baea9fc6f36fc75643f5))
- **config:** Document every key, and a test that keeps it so ([d4b3af8](https://github.com/CPT-Dawn/Hoarder/commit/d4b3af8d91518165d9eb6a93b7e0886b506bb280))
- **readme:** From work in progress to a proper front door ([8c5e3d1](https://github.com/CPT-Dawn/Hoarder/commit/8c5e3d12b753698801411fcd78a9b72758cf9fab))
- Add CONTRIBUTING and issue forms that ask for hoarder doctor ([b317a8c](https://github.com/CPT-Dawn/Hoarder/commit/b317a8c26c3e322d17ea46239d2986467cf1c680))
- **release:** A checklist to fill in before the tag, not after ([db7399a](https://github.com/CPT-Dawn/Hoarder/commit/db7399ae3bad678b2415cc6425e069d61cb47d69))

### Tests

- **shot:** Prove 10-bit outputs keep all 30 bits in a 16-bit PNG ([b21e975](https://github.com/CPT-Dawn/Hoarder/commit/b21e975ff0bd0976a116e46a6a4b438cf8520b55))
- **shot:** Cover screencopy fallback, KWin-style exit 3 and multi-output ([5d48388](https://github.com/CPT-Dawn/Hoarder/commit/5d483889bcc7528ffe278607d9ae391e225f15fd))
- **shot:** Hold 4K shot-to-clipboard to 150 ms, stopwatch in release ([4f33569](https://github.com/CPT-Dawn/Hoarder/commit/4f335696b027566eb4449e27b4e2d3dcaf4d7032))
- **clipboard:** No data control, no dice, exit 3 ([0cb6906](https://github.com/CPT-Dawn/Hoarder/commit/0cb6906b854c8fdf35b9a5ce64bf7718f6d15146))
- **overlay:** Cross-monitor drags, cancels and a 1:1 eyeball check ([b6c1cd2](https://github.com/CPT-Dawn/Hoarder/commit/b6c1cd28449ce2c9307f7d1b1ae5a93ef5fc04e2))
- **e2e:** Drain hoarder's pipes so fat PNGs stop clogging them ([226f264](https://github.com/CPT-Dawn/Hoarder/commit/226f264faa4a06233a0c6d3724686885dd2a2661))
- **config:** The default file grew a [theme], so save moved down ([1791dfe](https://github.com/CPT-Dawn/Hoarder/commit/1791dfe3ec0b0b223d7d4d04535a030ceb77a5c2))
- **notify:** Badges reach the bubble, and split files each get one ([d57d484](https://github.com/CPT-Dawn/Hoarder/commit/d57d484e97f958d87dc0710563ffe0b8ed41e8c0))
- **windows:** Sway and Hyprland replies, parsed from the fixtures ([6553933](https://github.com/CPT-Dawn/Hoarder/commit/6553933ea3ac99c919c04ae9b97a860f7a84ef25))
- **budget:** One scale to rule CI's slower clocks ([e87479d](https://github.com/CPT-Dawn/Hoarder/commit/e87479dcab5ee2deae1031f6e7e787299e01e96a))
- **clipboard:** Stop counting half-written lines as done ([946d234](https://github.com/CPT-Dawn/Hoarder/commit/946d2346348e573f9aa820f4a451ff6e8b7d8026))
- **bus:** Call Structure by its new name before clippy does ([ba78492](https://github.com/CPT-Dawn/Hoarder/commit/ba78492210565269a29c730a7f83b140859c9919))
- **privacy:** Swap a too-real AWS key id for a proper EXAMPLE ([6589479](https://github.com/CPT-Dawn/Hoarder/commit/6589479a24bf8024210e2fffa52e5220457cc2b0))
- **store:** Prove a v1 History grows its clips_text without tears ([7263860](https://github.com/CPT-Dawn/Hoarder/commit/72638606c53d838ae28bfecda0e1bb9b3f4e0083))
- **e2e:** Give the harness text fields that actually paste ([1c93f9c](https://github.com/CPT-Dawn/Hoarder/commit/1c93f9cbd2f3694d639301600ef8d5595c7b66e0))
- **picker:** Wait for the key to land before judging the preview ([8ef7b1f](https://github.com/CPT-Dawn/Hoarder/commit/8ef7b1f52e9901d661a56802d61eba3c875d8151))
- **budgets:** Weigh the idle Daemon with 1,000 Clips in History ([f6d81f8](https://github.com/CPT-Dawn/Hoarder/commit/f6d81f8e79b8f24fc088bc1af2bcdc948d54f2b0))
- **delay:** Let the Overlay finish fading in before judging its dim ([b9dae8f](https://github.com/CPT-Dawn/Hoarder/commit/b9dae8f4e362b183d01680ca82014b0439fd05db))
- **overlay:** Give grim a second chance in the Overlay helper ([af4216f](https://github.com/CPT-Dawn/Hoarder/commit/af4216fd7307ddc909e488666e76b739fab51016))
- **daemon:** Let History settle before counting idle wakeups ([2671e30](https://github.com/CPT-Dawn/Hoarder/commit/2671e30503ea6de028a8333974d8729621afbd34))
- **ipc:** Catch live reload trading a half-saved config for defaults ([05b3851](https://github.com/CPT-Dawn/Hoarder/commit/05b385102a4304dc24fa43f51ea470d74adfb617))
- **budgets:** Track the Daemon's memory instead of capping it ([dd550b6](https://github.com/CPT-Dawn/Hoarder/commit/dd550b6bd33857b0f1b2d81bc3a2e697f1a3832f))
- **dist:** Let service enable fail honestly without a Daemon ([6e643c0](https://github.com/CPT-Dawn/Hoarder/commit/6e643c0fe9617703e1bc1acd2d911669d5231693))

### Build and CI

- Fmt, clippy, MSRV, deny and a Sway that never sees daylight ([27d9f07](https://github.com/CPT-Dawn/Hoarder/commit/27d9f075a107fe470c6d53c7340884c984eba75b))
- Strip sway's realtime ambitions inside the container ([4310f8f](https://github.com/CPT-Dawn/Hoarder/commit/4310f8f832208c58b9b44e5682c56f51afbc33df))
- **deps:** Give wl-copy the xdg-mime it sniffs PNGs with ([7e08030](https://github.com/CPT-Dawn/Hoarder/commit/7e08030920133c7d649fbe7cad27abe871d8d8f5))
- **deps:** Hand Ubuntu jobs the xkbcommon that sctk builds against ([25024e1](https://github.com/CPT-Dawn/Hoarder/commit/25024e17c9c956e9adf54debf738b9e6a8dc8366))
- Let fix/** branches prove themselves too ([dbe7673](https://github.com/CPT-Dawn/Hoarder/commit/dbe7673df581c303e6083904b6338feb9bb2a94d))
- **deps:** Pin age 0.11 and excuse its build-time macro fossils ([5497a53](https://github.com/CPT-Dawn/Hoarder/commit/5497a53a6d66818179f5fcc32fa7ae97c1abbc40))
- **release:** Tag-driven pipeline, AUR quartet and a budget referee ([a3292bd](https://github.com/CPT-Dawn/Hoarder/commit/a3292bde2c42bcb6519afdce2ebaade20dc5dc21))
- **release:** Run container jobs in bash, give builder a real HOME ([684380c](https://github.com/CPT-Dawn/Hoarder/commit/684380c4ff25bbe4458b918245fedc3d9f2957f4))
- **shm:** Give 4K frames room to breathe in /dev/shm ([39d7a4c](https://github.com/CPT-Dawn/Hoarder/commit/39d7a4ce909b659768fada0ce2221f4d7a3111a1))

### Chores

- **agents:** Teach the robots where the issues live ([6a7d48b](https://github.com/CPT-Dawn/Hoarder/commit/6a7d48bca169ba75f7ae7e73c81cc28d6ab4c7e4))
- **git:** Keep agent worktrees out of the hoard ([6f12b22](https://github.com/CPT-Dawn/Hoarder/commit/6f12b22f1cef660bc748e650729ab6201d2c870a))
- **deny:** Let cosmic-text's retired font parser slide, for now ([635b1bd](https://github.com/CPT-Dawn/Hoarder/commit/635b1bd0f62ddefdb3febd39f20a1dcf25268024))
- **clippy:** Box the clipboard, name the failure ([9729a5d](https://github.com/CPT-Dawn/Hoarder/commit/9729a5dd9fd278060e5915e0adb72084e8974e0e))


