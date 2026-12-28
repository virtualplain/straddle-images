# virtualplain/straddle-base

Debian 13 with a C and C++ toolchain, CMake, Python 3, Git, SQLite, `jq`, `ripgrep`, `fd`, `tmux` and other common command line tools.

The other images start from this image. Use it as the start of your own image:

```dockerfile
FROM virtualplain/straddle-base
RUN apt-get update && apt-get install -y postgresql-client
```
