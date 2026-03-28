extends Control

@onready var slider1= $SliderVBox/MarginContainer1/HSlider;
@onready var slider2= $SliderVBox/MarginContainer2/HSlider2;
@onready var slider3= $SliderVBox/MarginContainer3/HSlider3;
@onready var slider4= $SliderVBox/MarginContainer4/HSlider4;
@onready var sliders = [slider1, slider2, slider3, slider4]
@onready var vbox = $SliderVBox;
@onready var nnVisual = $NN_visual

@onready var currLayer = 1;
@export var inputLayers = [1];
@export var outputLayers = [2];
@export var hiddenLayers = [1];

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	print(hiddenLayers)

#func _on_draw() -> void:
	#draw_circle(Vector2(100., 100.), 1000., Color.GREEN)
	##pass # Replace with function body.


func _on_layer_button_button_down() -> void:
	var layers =  vbox.get_children();
	if currLayer+1 <= layers.size():
		layers[currLayer].visible = true;
		hiddenLayers.append( sliders[currLayer].value )
		currLayer = currLayer+1
		
		nnVisual.queue_redraw()  # Redraw the network
func _on_layer_killer_button_down() -> void:
	var layers =  vbox.get_children(); 
	if currLayer > 0:
		currLayer -= 1;	
		layers[currLayer].visible = false;
		hiddenLayers.pop_back()
		nnVisual.queue_redraw()


func _on_h_slider_value_changed(value: float) -> void:
	hiddenLayers[0] = value
	nnVisual.queue_redraw()
func _on_h_slider_2_value_changed(value: float) -> void:
	hiddenLayers[1] = value
	nnVisual.queue_redraw()
func _on_h_slider_3_value_changed(value: float) -> void:
	hiddenLayers[2] = value
	nnVisual.queue_redraw()
func _on_h_slider_4_value_changed(value: float) -> void:
	hiddenLayers[3] = value
	nnVisual.queue_redraw()
