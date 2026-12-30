# .dotfiles


## Colours

| Theme | Bash | Zsh |
|---|---|---|
| Desert Sand | `PS1="\[\e[38;5;216m\]\u\[\e[38;5;220m\]@\[\e[38;5;222m\]\h \[\e[38;5;229m\]\w \[\033[0m\]$ "` | `export PS1="%{%F{216}%}%n%{%F{220}%}@%{%F{222}%}%m %{%F{229}%}%1~ %{%f%}$ "` |
| Ocean Blue | `PS1="\[\e[38;5;39m\]\u\[\e[38;5;45m\]@\[\e[38;5;51m\]\h \[\e[38;5;195m\]\w \[\033[0m\]$ "` | `export PS1="%{%F{39}%}%n%{%F{45}%}@%{%F{51}%}%m %{%F{195}%}%1~ %{%f%}$ "` |
| Twilight | `PS1="\[\e[38;5;33m\]\u\[\e[38;5;69m\]@\[\e[38;5;105m\]\h \[\e[38;5;141m\]\w \[\033[0m\]$ "` | `export PS1="%{%F{33}%}%n%{%F{69}%}@%{%F{105}%}%m %{%F{141}%}%1~ %{%f%}$ "` |
| Violet Pink | `PS1="\[\e[38;5;165m\]\u\[\e[38;5;171m\]@\[\e[38;5;213m\]\h \[\e[38;5;219m\]\w \[\033[0m\]$ "` | `export PS1="%{%F{165}%}%n%{%F{171}%}@%{%F{213}%}%m %{%F{219}%}%1~ %{%f%}$ "` |
| Autumn Leaves | `PS1="\[\e[38;5;216m\]\u\[\e[38;5;160m\]@\[\e[38;5;202m\]\h \[\e[38;5;131m\]\w \[\033[0m\]$ "` | `export PS1="%{%F{216}%}%n%{%F{160}%}@%{%F{202}%}%m %{%F{131}%}%1~ %{%f%}$ "` |
| Void | `PS1="\[\e[38;5;107m\]\u\[\e[38;5;65m\]@\[\e[38;5;107m\]\h \[\e[38;5;229m\]\w \[\033[0m\]$ "` | `export PS1="%{%F{107}%}%n%{%F{065}%}@%{%F{107}%}%m %{%F{229}%}%1~ %{%f%}$ "` |

<img src="terminal_themes.svg" width="100%">

## Houdini

### Set the primary GPU

Find the available GPUs:
```bash
lspci -D | grep 'VGA'
```

| GPU             | Address        |
| --------------- | -------------- |
| Quadro P620     | `0000:17:00.0` |
| Quadro RTX 5000 | `0000:65:00.0` |


Select the address of the necessary GPU and add a rule:
```bash
GPU="0000:65:00.0"
echo "SUBSYSTEM==\"drm\", ENV{DEVTYPE}==\"drm_minor\", KERNEL==\"card[0-9]*\", KERNELS==\"$GPU\", TAG+=\"mutter-device-preferred-primary\"" | sudo tee /etc/udev/rules.d/61-mutter-primary-gpu.rules
```
   
