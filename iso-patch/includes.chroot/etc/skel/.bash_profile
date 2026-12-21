# KaliopOS: birinchi ekranda (tty1) avtomatik ishga tushadi
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  export KALIOPOS_OS=1
  while true; do
    startx -- -keeptty >>"$HOME/.kaliopos.log" 2>&1
    sleep 1
  done
fi
[ -f ~/.bashrc ] && . ~/.bashrc
