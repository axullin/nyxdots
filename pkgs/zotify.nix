{
  fetchFromGitHub,
  fetchPypi,
  ffmpeg,
  lib,
  python313Packages,
}:
let
  py = python313Packages;

  protobuf320 = py.buildPythonPackage {
    pname = "protobuf";
    version = "3.20.1";
    format = "setuptools";

    src = fetchPypi {
      pname = "protobuf";
      version = "3.20.1";
      hash = "sha256-rcMVZtAn9F7+P0TutbHzKdpDiRY01hx1pZROm+bdQsk=";
    };

    # pkg_resources is only used by this package's macOS-specific build path.
    postPatch = ''
      substituteInPlace setup.py --replace-fail "import pkg_resources" ""
    '';

    nativeBuildInputs = [ py.setuptools ];
    doCheck = false;

    meta = {
      description = "Protocol Buffers runtime pinned for Zotify's generated code";
      license = lib.licenses.bsd3;
    };
  };

  librespot = py.buildPythonPackage {
    pname = "librespot";
    version = "0.0.16";
    format = "setuptools";

    src = fetchFromGitHub {
      owner = "Googolplexed0";
      repo = "librespot-python";
      rev = "55ffd1dd02781a434a6cafef1a85e3f87efa80fc";
      hash = "sha256-Kk2T1OFq6w9fwd4saweGjJg8TyjxbCIVZnOkzTKT0cg=";
    };

    propagatedBuildInputs = with py; [
      defusedxml
      pycryptodomex
      pyogg
      protobuf320
      requests
      websocket-client
      zeroconf
    ];

    nativeBuildInputs = [ py.setuptools ];
    doCheck = false;

    meta = {
      description = "Python Spotify client library used by Zotify";
      homepage = "https://github.com/Googolplexed0/librespot-python";
      license = lib.licenses.asl20;
    };
  };
in
py.buildPythonApplication {
  pname = "zotify";
  version = "0.22.2";
  format = "pyproject";

  src = fetchFromGitHub {
    owner = "Googolplexed0";
    repo = "zotify";
    rev = "a168cd111f6b76f913ea7638d88a67eabb2c4ada";
    hash = "sha256-XF3EMkcuMM77CTBu+Dp7aGXkhkQ2ZKQJqpQDWTNK2Sc=";
  };

  postPatch = ''
    substituteInPlace zotify/config.py \
      --replace-fail "cls.get_login5_from_args(args)" "cls.login5_from_args(args)"
    substituteInPlace zotify/config.py \
      --replace-fail \
        "cls.OAUTH = cls.oauth_create(Zotify.CONFIG.get_api_client_id()).run_callback_server().request_token()" \
        "cls.OAUTH = cls.oauth_create(Zotify.CONFIG.get_api_client_id()); cls.OAUTH.flow()"
  '';

  build-system = with py; [
    setuptools
    wheel
  ];

  dependencies = with py; [
    ffmpy
    music-tag
    pillow
    pkce
    protobuf320
    pwinput
    tabulate
    tqdm
    wcwidth
    librespot
  ];

  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [ ffmpeg ])
  ];
  doCheck = false;

  meta = {
    description = "Customizable music and podcast downloader";
    homepage = "https://github.com/Googolplexed0/zotify";
    license = lib.licenses.unlicense;
    mainProgram = "zotify";
    platforms = lib.platforms.linux;
  };
}
