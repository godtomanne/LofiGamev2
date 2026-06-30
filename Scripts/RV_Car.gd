extends ColorRect
# 這份 MVP 用 ColorRect 當房車（純色方塊，免素材即可跑）。
# 之後換成圖片時，把上面改成 extends Sprite2D，邏輯完全相同。

# ── 可微調參數（在 Inspector 的 RV_Car 節點上就能即時調整）──────────────

# 晃動「高度」：上下震動的振幅，單位是像素。數字越大車子晃得越誇張。
# 像素風建議 1.0 ~ 2.0，模擬避震器路面微震。
@export var bounce_height: float = 1.5

# 晃動「速度」：主震動的頻率。數字越大車子抖得越快。
@export var bounce_speed: float = 6.0

# 副震動：疊加一個不同頻率的 sin，讓晃動看起來不那麼規律、更像真實路面。
@export var secondary_height: float = 0.5   # 副震動高度（像素）
@export var secondary_speed: float = 11.0   # 副震動速度（故意用非整數倍，避免同步）

# ──────────────────────────────────────────────────────────────────

# 記錄車子一開始擺好的位置，所有晃動都以這個原點為基準上下偏移。
var _base_position: Vector2

# 累積的時間，用來餵給 sin()。
var _time: float = 0.0


func _ready() -> void:
	# 把編輯器裡擺好的位置存起來當作「靜止原點」。
	_base_position = position


func _process(delta: float) -> void:
	_time += delta

	# 主震動 + 副震動疊加，產生不完全規律的上下抖動。
	var offset_y: float = sin(_time * bounce_speed) * bounce_height
	offset_y += sin(_time * secondary_speed) * secondary_height

	# 車子 X 軸完全不動，只改 Y。
	position = _base_position + Vector2(0.0, offset_y)
