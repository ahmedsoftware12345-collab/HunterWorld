
extends Node2D

const SPEED = 260.0
var player = Vector2(640, 380)
var monster = Vector2(900, 380)
var player_hp = 100.0
var monster_hp = 100.0

func _process(delta):
    var direction = Vector2.ZERO
    direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

    if direction.length() > 1:
        direction = direction.normalized()

    player += direction * SPEED * delta
    player.x = clamp(player.x, 30, 1250)
    player.y = clamp(player.y, 110, 690)

    if monster_hp > 0:
        var distance = player - monster
        if distance.length() > 100:
            monster += distance.normalized() * 90 * delta
        else:
            player_hp = max(0, player_hp - 3 * delta)

    if Input.is_action_just_pressed("ui_accept") and monster_hp > 0:
        if player.distance_to(monster) < 180:
            monster_hp = max(0, monster_hp - 25)

    if player_hp <= 0:
        player_hp = 100
        player = Vector2(640, 380)

    queue_redraw()

func _draw():
    draw_rect(Rect2(0, 0, 1280, 720), Color("#10182b"))

    for x in range(0, 1280, 64):
        draw_line(Vector2(x, 100), Vector2(x, 720), Color("#293b55"), 1)

    for y in range(100, 720, 64):
        draw_line(Vector2(0, y), Vector2(1280, y), Color("#293b55"), 1)

    draw_rect(Rect2(0, 0, 1280, 90), Color("#080e20"))
    draw_string(ThemeDB.fallback_font, Vector2(30, 45), "HUNTER WORLD", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color.WHITE)

    draw_circle(player + Vector2(0, 22), 25, Color("#000000"))
    draw_circle(player, 22, Color("#e6c2a5"))
    draw_circle(player + Vector2(0, 8), 24, Color("#304c87"))
    draw_circle(player + Vector2(0, -12), 18, Color("#283047"))

    if monster_hp > 0:
        draw_circle(monster + Vector2(0, 20), 35, Color("#000000"))
        draw_circle(monster, 32, Color("#8f405e"))
        draw_circle(monster + Vector2(-10, -5), 4, Color("#ffdb8a"))
        draw_circle(monster + Vector2(10, -5), 4, Color("#ffdb8a"))

    draw_rect(Rect2(30, 105, 220, 16), Color("#392333"))
    draw_rect(Rect2(30, 105, 220 * player_hp / 100, 16), Color("#45d58b"))

    if monster_hp > 0:
        draw_rect(Rect2(monster.x - 40, monster.y - 55, 80, 8), Color("#392333"))
        draw_rect(Rect2(monster.x - 40, monster.y - 55, 80 * monster_hp / 100, 8), Color("#e65d77"))

    draw_string(ThemeDB.fallback_font, Vector2(30, 690), "WASD / Arrows: Move     Space: Attack", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
