import os

config = open("/home/meow/src/meowfiles/home/.config/sway/config").read()
if ",ru" in config:
    config = config.replace(",ru", ",ua")
elif ",ua" in config:
    config = config.replace(",ua", ",ru")


open("/home/meow/src/meowfiles/home/.config/sway/config", "w").write(config)
os.system("swaymsg 'reload'")
