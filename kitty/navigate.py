# Cambia al panel vecino; si no hay ninguno en esa dirección, envía la tecla al
# programa. Así Ctrl+L sigue limpiando la pantalla y Ctrl+J/K funcionan en fzf.
# Uso en kitty.conf: map ctrl+h kitten navigate.py left ctrl+h
from kittens.tui.handler import result_handler
from kitty.key_encoding import KeyEvent, parse_shortcut


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, result, target_window_id, boss):
    window = boss.window_id_map.get(target_window_id)
    tab = boss.active_tab
    if window is None or tab is None:
        return

    direction, shortcut = args[1], args[2]
    if tab.neighboring_group_id(direction):
        tab.neighboring_window(direction)
        return

    mods, key = parse_shortcut(shortcut)
    event = KeyEvent(
        mods=mods,
        key=key,
        shift=bool(mods & 1),
        alt=bool(mods & 2),
        ctrl=bool(mods & 4),
        super=bool(mods & 8),
        hyper=bool(mods & 16),
        meta=bool(mods & 32),
    ).as_window_system_event()
    window.write_to_child(window.encoded_key(event))
