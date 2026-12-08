# sinty-coreutils

The commands SintyOS ships in place of the shell scripts a Linux system usually installs. SintyOS
ships no `bash`, so the scripts that packages put in `/usr/bin` are replaced by one Foundation
program. It picks the tool from the name it was started under, so each command is a symbolic link
to the same binary. Options, output, messages and exit statuses follow the script each tool
replaces.

| Command | Replaces |
| --- | --- |
| `zcat`, `gunzip`, `uncompress` | gzip's wrappers around `gzip -d` |
| `zgrep`, `zegrep`, `zfgrep`, `zdiff`, `zcmp`, `zless`, `zmore` | gzip's scripts for compressed files |
| `xzgrep`, `xzdiff`, `xzless`, `lzgrep`, ... | the same scripts from xz |
| `bzgrep`, `bzdiff`, `bzless`, ... | the same scripts from bzip2 |
| `zstdgrep`, `zstdless`, ... | the same scripts from zstd |
| `resolvconf` | openresolv 3.13.2, with its libc subscriber |
| `wg-quick` | wg-quick from wireguard-tools |
| `ssh-copy-id` | ssh-copy-id from OpenSSH |
| `wcurl` | wcurl 2026.01.05 from curl |
| `gamemoderun`, `gamemodelist` | the launchers from GameMode |
| `mangohud` | the launcher from MangoHud |
| `usb-devices` | usb-devices from usbutils |
| `xdg-user-dir` | xdg-user-dir from xdg-user-dirs |
| `105b`, `1199`, `14c3`, `2c7c` and their `vendor:product` names | ModemManager's FCC unlock scripts, for `fcc-unlock.d` |

`feed-pager` is internal: `zless` and `zmore` use it to feed the pager.

Where the scripts call other programs, such as `gzip`, `grep`, `ip`, `wg`, `nft`, `ssh`, `curl`
or `qmicli`, the tools call the same programs. They need a shell only for commands written in a
configuration: `wg-quick` runs the `PreUp`, `PostUp`, `PreDown` and `PostDown` hooks with
`sh -c`, and `resolvconf` runs `libc_restart` from `resolvconf.conf` the same way.

## Build

```
make build
make test
make check
```

`make install` installs `/usr/bin/sinty-coreutils`; each command is then a symbolic link to it:

```
ln -s sinty-coreutils /usr/bin/zgrep
```

## License

GPL-3.0-only.
