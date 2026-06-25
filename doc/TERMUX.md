# Building MGEN in Termux

MGEN can be built directly inside Termux as a native Android command-line
program. The build uses the pinned upstream Protolib submodule and does not
require Android Studio, Gradle, or the Android NDK.

Install Termux from F-Droid or GitHub, then install the build dependencies:

```sh
pkg update
pkg install git clang make libpcap
```

Clone and build:

```sh
git clone --recursive https://github.com/melkael/mgen_android.git
cd mgen_android/makefiles
make -f Makefile.termux -j"$(nproc)"
make -f Makefile.termux install
```

If the repository was cloned without `--recursive`, initialize Protolib before
building:

```sh
git submodule update --init --recursive
```

The default install target copies `mgen` to `$PREFIX/bin`. To install the helper
tools as well:

```sh
make -f Makefile.termux install-tools
```

The default build links against Termux's `libpcap` package so MGEN's `CLONE`
pattern and `pcap2mgen` utility are available. To build without libpcap:

```sh
make -f Makefile.termux PCAP=0
make -f Makefile.termux PCAP=0 install
```

The Termux build disables MGEN's legacy SysV shared-memory GPS/payload-manager
support by default because Android/Bionic does not provide `sys/shm.h`.
Consequently, `mpmgr` is not built by default.

The convenience script performs submodule initialization, builds with all
available cores, and installs `mgen`:

```sh
./install-termux.sh
```

Android may restrict privileged networking operations on unrooted devices.
Normal TCP and UDP generation/listening should work in Termux; raw capture,
interface binding, and realtime priority boosting may require elevated
permissions or may be blocked by the device.
