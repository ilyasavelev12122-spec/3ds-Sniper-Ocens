#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITARM)),)
$(error "Please set DEVKITARM in your environment. export DEVKITARM=<path to>devkitARM")
endif

TARGET      := sniper_new_australia
BUILD       := build

# Ищем исходники в корне
SOURCES     := .

export OUTPUT   := $(CURDIR)/$(TARGET)

# ВОТ ТУТ МЫ УКАЗЫВАЕМ ПУТИ К БИБЛИОТЕКАМ 3DS
export DEVKITPRO ?= /opt/devkitpro
export INCLUDE  := -I$(DEVKITPRO)/libctru/include -I$(DEVKITPRO)/libcitro2d/include -I$(DEVKITPRO)/libcitro3d/include
export LIBPATHS := -L$(DEVKITPRO)/libctru/lib -L$(DEVKITPRO)/libcitro2d/lib -L$(DEVKITPRO)/libcitro3d/lib

# Флаги компиляции
export CFLAGS   := -g -Wall -O2 -mword-relocations -fomit-frame-pointer -ffunction-sections
export LDFLAGS  := -g -specs=$(DEVKITPRO)/libctru/lib/3dsx.specs

LIBS            := -lcitro2d -lcitro3d -lctru -lm

OBJS := main.o

$(OUTPUT).elf: $(OBJS)
	@echo linking $(notdir $@)
	@arm-none-eabi-gcc $(LDFLAGS) $(OBJS) $(LIBPATHS) $(LIBS) -o $@

main.o: main.c
	@echo compiling $(notdir $<)
	@arm-none-eabi-gcc $(CFLAGS) $(INCLUDE) -c $< -o $@

# Утилита 3dsxtool лежит в папке bin
$(OUTPUT).3dsx : $(OUTPUT).elf
	@$(DEVKITPRO)/tools/bin/3dsxtool $< $@

clean:
	@rm -f *.o *.elf *.3dsx
