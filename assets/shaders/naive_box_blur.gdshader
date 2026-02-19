shader_type canvas_item;

//Maximum Buffer size, radius of 25
const int MAX_LIST_SIZE = 2602;

//sample size around pixel to find new color
uniform float radius = 1;

void fragment() {
    
    vec2 pixel_size = TEXTURE_PIXEL_SIZE;
    
    // Calculate the dimensions of the sampling grid (e.g., radius 1 = 3x3 grid).
    int n_columns = int(radius*2.0+1.0);
    int n_rows = int(radius*2.0+1.0);
    int n_elements = n_columns*n_rows;
    
    // An array to temporarily store the color data of every pixel in the grid.
    vec4 pixel_list[MAX_LIST_SIZE];

    int index = 0; 
    // Nested loop to traverse the grid from top-left to bottom-right.
    for (int i = 0; i < n_columns; i++) {
        for (int n = 0; n < n_rows; n++) {
            // Calculate the UV coordinate offset for the current neighbor.
            // Starts at -radius and moves step-by-step across the grid.
            vec2 offset = vec2(-pixel_size.x*radius+float(i)*pixel_size.x, -pixel_size.y*radius+float(n)*pixel_size.x);
            
            // Ensure the sampling coordinate doesn't go outside the [0, 1] texture bounds.
            vec2 sample_UV = clamp(offset+UV, vec2(0.0), vec2(1.0));
            
            // Fetch the color from the texture and store it in our list.
            pixel_list[index] = vec4(texture(TEXTURE, sample_UV));
            index++;
        }
    }

    // Initialize a variable to accumulate the color values.
    vec4 sum_of_colors = vec4(0.0);
    
    // Loop through the stored list of neighbor colors and sum them up.
    for (int i = 0; i < n_elements; i++) {
        sum_of_colors += pixel_list[i];
    }

    // Divide the total sum by the number of samples to find the mean (average) color.
    vec4 new_color = sum_of_colors / float(n_columns*n_rows); 
    
    // Apply the averaged color to the current pixel (output).
    COLOR = new_color;
}