extends Control

var layers = [1,4,5,2];

# Drawing area
@export var max_y = 0;
@export var min_y = 500;
@export var max_x = 500;
@export var min_x = 600;

func lerp(a: float,b: float,t: float) -> float:
	return a + (b-a)*t
	
func invLerp(a:float, b:float, c:float) -> float:
	return (c-a)/(b-a)

func _draw():
	var hLayers: Array = get_parent().hiddenLayers;
	var nInputs: Array = get_parent().inputLayers;
	var nOutputs:Array = get_parent().outputLayers;

	var layers = [];  layers.append_array(nInputs); layers.append_array(hLayers); layers.append_array(nOutputs)
	const r = 15.0; const outline =  2.0;
	var n = layers.size()
	var x: float; var t: float;
	var y: float
	
	var circlePositions = [];
	for layer in range(n):
		t =  float(layer) /n ; # (n-1);
		x = lerp(min_x, max_x, t)
		var layerPositions = [];
		
		for hi in range(layers[layer]):
			var ty = 0.5 if layers[layer] == 1 else float(hi) /(layers[layer]-1);
			y = lerp(min_y, max_y, ty)
			layerPositions.push_back(Vector2(x,y))
			#draw_circle(Vector2(x,y), r, Color.BLACK)
			#draw_circle(Vector2(x,y), r-outline, Color.RED)
		circlePositions.push_back(layerPositions)
		

	for layer in range(n):
		for idx in range(layers[layer]):
			var pos = circlePositions[layer][idx]
			
			# Draw connections
			if layer < n-1:
				for idx2 in range(layers[layer+1]):
					var pos2 = circlePositions[layer+1][idx2]
					draw_line(pos,pos2, Color.BLACK)
					
			# Draw nodes
			draw_circle(pos, r, Color.BLACK)
			draw_circle(pos, r-outline, Color.RED)
		
	#draw_circle(Vector2(600., 100.), 100., Color.GREEN)
