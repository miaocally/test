CC = sdcc
TARGET = led_blink

all: $(TARGET).hex

$(TARGET).hex: $(TARGET).ihx
	packihx $(TARGET).ihx > $(TARGET).hex

$(TARGET).ihx: main.c
	$(CC) main.c -o $(TARGET).ihx

clean:
	rm -f *.hex *.ihx *.lst *.map *.rel *.rst *.sym *.lk