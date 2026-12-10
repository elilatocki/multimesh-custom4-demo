# multimesh-custom4-demo

This is a quick demonstration of using the `INSTANCE_CUSTOM_0` through `INSTANCE_CUSTOM_3` shader variables introduced in [this Godot 4.8-dev fork](https://github.com/elilatocki/godot-8666/tree/multimesh-custom-data). There are hardware vertex attribute limitations that need to be addressed here, especially for OpenGL/GLES where `MAX_VERTEX_ATTRIBS` is usually limited to 16.

It works on a 4070 Ti in Forward+ on Vulkan and DX12, but exceeds the limit in compatibility mode.

[Relevant Godot proposal.](https://github.com/godotengine/godot-proposals/issues/8666)

![alt text](preview.png)
