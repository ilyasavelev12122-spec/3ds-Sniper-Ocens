#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

TARGET      := sniper_new_australia

# Указываем полные пути к инструментам внутри контейнера
PREFIX      := /opt/devkitpro/devkitARM/bin/arm-none-eabi-
CC          := $(PREFIX)gcc

export DEVKITPRO ?= /opt/devkitpro
export INCLUDE  := -I$(DEVKITPRO)/libctru/include -I$(DEVKITPRO)/libcitro2d/include -I$(DEVKITPRO)/libcitro3d/include
export LIBPATHS := -L$(DEVKITPRO)/libctru/lib -L$(DEVKITPRO)/libcitro2d/lib -L$(DEVKITPRO)/libcitro3d/lib

export CFLAGS   := -g -Wall -O2 -mword-relocations -fomit-frame-pointer -ffunction-sections
export LDFLAGS  := -g -specs=$(DEVKITPRO)/libctru/lib/3dsx.specs

LIBS            := -lcitro2d -lcitro3d -lctru -lm

OBJS := main.o

$(TARGET).elf: $(OBJS)
	@echo linking $@
	@$(CC) $(LDFLAGS) $(OBJS) $(LIBPATHS) $(LIBS) -o $@

main.o: main.c
	@echo compiling $<
	@$(CC) $(CFLAGS) $(INCLUDE) -c $< -o $@

$(TARGET).3dsx : $(TARGET).elf
	@/opt/devkitpro/tools/bin/3dsxtool $< $@

clean:
	@rm -f *.o *.elf *.3dsx
