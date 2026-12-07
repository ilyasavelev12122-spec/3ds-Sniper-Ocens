#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITARM)),)
$(error "Please set DEVKITARM in your environment. export DEVKITARM=<path to>devkitARM")
endif

TOPDIR ?= $(CURDIR)
include $(DEVKITARM)/3ds_rules

TARGET      := sniper_new_australia
BUILD       := build
# Ищем прямо в корне
SOURCES     := .

APP_TITLE       := Sniper Clicker
APP_DESCRIPTION := Test Clicker
APP_AUTHOR      := Your Name

export OUTPUT   := $(CURDIR)/$(TARGET)
export TOPDIR   := $(CURDIR)

export INCLUDE  := -I$(CURDIR) -I$(CURDIR)/$(BUILD)
export LIBPATHS := $(foreach dir,$(LIBDIRS),-L$(CURDIR)/$(dir))

export CFLAGS   := -g -Wall -O2 -mword-relocations \
                   -fomit-frame-pointer -ffunction-sections
export CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions -std=gnu++11
export LDFLAGS  := -g

LIBS            := -lcitro2d -lcitro3d -lctru -lm

# Принудительно собираем main.o из main.c
OBJS := main.o

$(OUTPUT).elf: $(OBJS)
	@echo linking $(notdir $@)
	@$(CC) $(LDFLAGS) $(OBJS) $(LIBPATHS) $(LIBS) -o $@

main.o: main.c
	@echo compiling $(notdir $<)
	@$(CC) $(CFLAGS) $(INCLUDE) -c $< -o $@

$(OUTPUT).3dsx : $(OUTPUT).elf
	@3dsxtool $< $@

clean:
	@rm -f *.o *.elf *.3dsx *.smdh
