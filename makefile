# Makefile to build IBM1622Jr program

# compiler
CC := gcc

# source files
SRCS := ibm1622jr.c data.c commio.c audio.c cardio.c display.c select.c

# header files
HDRS := defines.h data.h commio.h audio.h cardio.h display.h select.h

# include directories
INCDIRS :=

# library directories
LIBDIRS :=

# libraries
LIBS := -lSDL2 -lSDL2_ttf -lSDL2_gfx -lSDL2_image -lSDL2_mixer -lpthread -lGLESv2

# defines
DEFINES := -DREADER_USB=USB_UR -DPUNCH_USB=USB_UL

# compiler flags
CFLAGS := -std=gnu17 -O3 -finline-functions -fmessage-length=0 -Wall -Wno-discarded-qualifiers -Wno-pointer-sign -Wno-unused-function

# object files
OBJS := $(SRCS:.c=.o)

# executable
EXEC := ibm1622jr

# default
all: $(EXEC)
 
# build executable
$(EXEC): $(OBJS) $(HDRS) makefile
	$(CC) -o $@ $(OBJS) $(LIBDIRS) $(LIBS) $(CFLAGS)
	sudo chown root $(EXEC)
	sudo chmod ug+s $(EXEC)
	sudo setcap cap_sys_admin+ep $(EXEC)

# build object files
$(OBJS): $(SRCS) $(@:.o=.c) $(HDRS) makefile
	$(CC) -o $@ $(@:.o=.c) -c $(INCDIRS) $(DEFINES) $(CFLAGS)

# clean workspace
clean:
	rm -f $(EXEC) $(OBJS)

.PHONY: all clean
