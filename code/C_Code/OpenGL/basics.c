#include <X11/Xlib.h>	// for X11 server because I am using i3 window manager
#include <GL/gl.h>		// OpenGL
#include <GL/glx.h>

#include <math.h>

#include <stdlib.h>		// for standard codes and stuff
#include <stdio.h>		// for standard error and output

void drawRect(float x, float y, float len, float hight, float r, float g, float b) {
	glBegin(GL_QUADS);
		glColor3f(r, g, b); glVertex2f(x, y);
		glColor3f(r, g, b); glVertex2f(x + len, y);
		glColor3f(r, g, b); glVertex2f(x + len, y + hight);
		glColor3f(r, g, b); glVertex2f(x, y + hight);
	glEnd();
}

int main() {
	float rad = 0.0f;	// radian value that we compute the sine of
	float val;			// float so the triangle will move up and down

    // 1. OPEN CONNECTION to the X Server
    Display *display = XOpenDisplay(NULL);
    Window root = DefaultRootWindow(display);

    // 2. CHOOSE VISUAL: Define color depth and buffering
    GLint att[] = { GLX_RGBA, GLX_DEPTH_SIZE, 24, GLX_DOUBLEBUFFER, None };
    XVisualInfo *vi = glXChooseVisual(display, 0, att);

    // 3. CREATE WINDOW: Standard Xlib call
    Colormap cmap = XCreateColormap(display, root, vi->visual, AllocNone);
    XSetWindowAttributes swa;
    swa.colormap = cmap;
    swa.event_mask = ExposureMask | KeyPressMask;

    Window win = XCreateWindow(display, root, 0, 0, 800, 800, 0, vi->depth, InputOutput, vi->visual, CWColormap | CWEventMask, &swa);
    XMapWindow(display, win);
    XStoreName(display, win, "Minimal 3D GUI");

    // 4. CREATE CONTEXT: Link the window to the GPU
    GLXContext glc = glXCreateContext(display, vi, NULL, GL_TRUE);
    glXMakeCurrent(display, win, glc);

    // 5. MAIN LOOP
    XEvent xev;
    while(rad <= 20) {
        //BUG: XNextEvent(display, &xev); next event is blocking, use pending
		XPeekEvent(display, &xev);
		
        // --- DRAWING SECTION ---
        glClear(GL_COLOR_BUFFER_BIT);

        //glBegin(GL_TRIANGLES); // Draw your GUI primitive
            //glColor3f(1.0f, 0.0f + val, 0.0f); glVertex2f(-0.5f, -0.5f);
            //glColor3f(0.0f, 1.0f, 0.0f + val); glVertex2f( 0.5f, -0.5f);
            //glColor3f(0.0f + val, 0.0f, 1.0f); glVertex2f( 0.0f,  0.5f);
        //glEnd();
		
		drawRect(0.0f, 0.0f, 0.800f, 0.002f, 0, 255, 0);

		rad += 0.05;
		val = sin(rad);

        glXSwapBuffers(display, win); // Show the frame
    }

	return 0;
}
