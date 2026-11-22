# aint no way ts german really just spelled leaves with an f :skull:

leafes = [
    {"pos": "-59 -41 27", "color": "orange"},
    {"pos": "-59 -40 28", "color": "orange"},
    {"pos": "-59 -41 28", "color": "orange"},
    {"pos": "-60 -40 29", "color": "orange"},
    {"pos": "-59 -39 29", "color": "orange"},
    {"pos": "-59 -41 29", "color": "orange"},
    {"pos": "-57 -40 28", "color": "orange"},
    {"pos": "-57 -40 29", "color": "orange"},
    {"pos": "-57 -40 30", "color": "orange"},
    {"pos": "-58 -41 29", "color": "orange"},
    {"pos": "-58 -41 28", "color": "yellow"},
    {"pos": "-60 -41 30", "color": "yellow"},
    {"pos": "-59 -40 30", "color": "yellow"},
    {"pos": "-59 -40 29", "color": "red"},
    {"pos": "-58 -40 29", "color": "red"},
    {"pos": "-57 -39 29", "color": "red"},
    {"pos": "-56 -41 29", "color": "red"},
    {"pos": "-57 -41 30", "color": "red"},
]

reset = "#file: ./village_leafes/reset\n"
for leaf in leafes:
    reset += "/setblock " + leaf["pos"] + " " + leaf["color"] + "_poplar_leaves\n"

reset += "/clone -125 -48 107 -125 -48 107 -69 -42 17\n"

blow = "#file: ./village_leafes/blow\n"
blow += "/advancement revoke @s only escapemap:use_leaf_rocket\n"
for leaf in leafes:
    blow += "/setblock " + leaf["pos"] + " air\n"
    blow += "/particle " + leaf["color"] + "_poplar_leaves " + leaf["pos"] + " 0.5 0.5 0.5 1 100 normal\n"

print(reset + "\n\n" + blow)