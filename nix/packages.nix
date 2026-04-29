{ pkgs, inputs }:

let
  # Custom st terminal
  customSt = import ./st.nix { inherit pkgs inputs; };

  # Zsh plugins
  zshPlugins = import ./zsh-plugins.nix { inherit pkgs inputs; };

  # All base packages
  basePackages = with pkgs; [
    # Shell & Terminal
    bash
    zsh
    tmux
    starship
    atuin
    fzf

    # CLI Tools
    lnav # log navigator, amazing, just add your own json config o describe the logfile (if it's not already supported automatically).
    ripgrep
    fd       # find alt
    tree
    sd # sed alt
    lsd # ls alt
    choose # cut alt
    hyperfine # time alt
    huniq
    zip
    ranger # cli file browser
    file # optional dep of ranger
    fastfetch
    tokei # count LoC
    tealdeer # tldr alt
    xclip
    bat
    less
    zoxide
    direnv
    nix-direnv
    stow

    ############################
    # dev tools
    # lazy so want to dump everything into my home env
    ############################
    git
    lazygit
    stdmanpages # gcc c++ std
    # linux-manual # linux kernel API
    # man-pages # linux dev

    inetutils # telnet, etc
    bintools # strings
    moreutils # errno
    socat

    jinja2-cli
    jq
    miller # like jq but for any tabular
    yq # jq for yaml
    sqlfluff # sql formatter / linter
    colorized-logs # ansi2txt remove color codes

    shellcheck
    shfmt
    nix-tree
    nixfmt

    python3 # beware confusing this one and the one for whichever package.

    # language servers and related
    python3Packages.ruff
    nil # nix lang serv
    vscode-langservers-extracted # html css json eslint
    bash-language-server
    yaml-language-server
    clang-tools
    marksman
    dprint
    ############################

    timewarrior
    buku # bookmarks
    btop

    texlive.combined.scheme-small

    gdu # du alt
    glow # render markdown in cli
    openssl

    # can use to generate qr codes of keys.
    (gnupg.override { guiSupport = true; })
    paperkey
    qrencode

    # fonts (`fc-list`)
    fira-code-symbols
    nerd-fonts.fira-code
    noto-fonts-color-emoji
    nerd-fonts.noto
    hack-font

    nix-index # nix-locate <cmd> to see what provides it

    # Personal GUI Applications
    firefox
    syncthing

    # pass needs wl-copy
    # wl-clipboard
    pass

    # w
    zoom-us

    anki
    yt-dlp
    obs-studio
    telegram-desktop
    discord
    chromium
    claude-code

    handlr # a better xdg-open?
    scrcpy # phone screen mirroring (scrcpy --video-source=display)
    leetcode-cli

    lutris

    android-studio
    android-file-transfer # mainly for eink device since phone has syncthing

    keymapp
    qbittorrent
    vlc
    mpv # better!?

    pandoc
    libreoffice
    gimp
    inkscape

    rofi
    helix
    delta  # for git diff
  ];
in

pkgs.symlinkJoin {
  name = "home-env";
  paths = basePackages ++ [ customSt zshPlugins ];

  postBuild = ''
    # Ensure proper FHS structure
    mkdir -p $out/{bin,lib,share,etc,include}

    # Add a marker file so we know this is our environment
    echo "home-config environment" > $out/etc/home-env-marker
  '';
}
