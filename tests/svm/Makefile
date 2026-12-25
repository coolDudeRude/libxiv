AS      := xivasm
ASFLAGS := -I../../include/svm

SRCS    := $(wildcard *.s)
TARGETS := $(SRCS:.s=.cfg)

.PHONY: all clean

all: $(TARGETS)

%.cfg: %.s
	$(AS) $(ASFLAGS) $< -o $@

clean:
	$(RM) *.cfg
