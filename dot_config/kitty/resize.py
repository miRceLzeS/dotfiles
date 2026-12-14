import json
from kittens.tui.handler import result_handler


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    direction = args[1]
    step = int(args[2]) if len(args) > 2 else 2

    opposite = {
        "left": "right",
        "right": "left",
        "top": "bottom",
        "bottom": "top",
    }

    increment = (
        -step if direction in ("left", "top") else step
    )

    w = boss.window_id_map.get(target_window_id)
    if w is None:
        return

    def rc(*args):
        return boss.call_remote_control(w, (
            "resize-window-edge",
            f"--match=id:{w.id}",
            *args,
        ))

    state = json.loads(rc("--operation=state"))
    edges = state["edges"]

    edge = direction
    if edge not in edges:
        edge = opposite[edge]

    if edge in edges:
        rc(
            f"--edge={edge}",
            f"--increment={increment}",
        )
