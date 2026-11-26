#version 450

layout(location = 0) in vec3 inPosition;

// lightMVP РїРµСЂРµРґР°С‘С‚СЃСЏ С‡РµСЂРµР· push constants
layout(push_constant) uniform PushConstants {
    mat4 lightMVP;
} pc;

void main() {
    gl_Position = pc.lightMVP * vec4(inPosition, 1.0);
}
