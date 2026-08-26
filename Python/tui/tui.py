import os, sys, platform, time
from math import cos
import argparse

NEWLINE = "\n"
RED = "\033[31m"
GREEN = "\033[32m"
YELLOW = "\033[33m"
RESET = "\033[0m"

def ui_clear():
    sys.stdout.write("\033[2J\033[H")
    sys.stdout.flush()

def move(x:int, y:int):
    sys.stdout.write(f"\033[{x};{y}H")
    sys.stdout.flush()

def down(x=1):
    sys.stdout.write(f"\033[{x:d}B")
    sys.stdout.flush()

def up(x=1):
    sys.stdout.write(f"\033[{x:d}A")
    sys.stdout.flush()

def right(x=1):
    sys.stdout.write(f"\033[{x:d}C")
    sys.stdout.flush()

def left(x=1):
    sys.stdout.write(f"\033[{x:d}D")
    sys.stdout.flush()

def ui_line(s:str, width:int):
    sys.stdout.write(f"{s:1s}"*width)
    sys.stdout.write(NEWLINE)
    sys.stdout.flush()

def hrow(row: dict)->None:
    """Draw a row of values."""
    for k, v in row.items():
        sys.stdout.write(f"{k:{v}}")
    sys.stdout.write(NEWLINE)

    return None

def title(title, center=True, l=">", r="<", width=72):
    sys.stdout.write(l*(width//2))
    sys.stdout.write(r*(width//2))
    sys.stdout.write("\r")
    dn = width - (len(title)+2)
    right(x=int(dn/2))
    
    print(title)

def progress_bar(x, s1="#", s2="-", width=72):
    
    width = width - 2 - 5 - 1
    n = int(round(x*width,0))
    sys.stdout.write("[")
    sys.stdout.write(f"{s1:s}"*n)
    sys.stdout.write(f"{s2:s}"*(width-n))
    sys.stdout.write("]")
    sys.stdout.write(f"{x*100.0:>5.0f}{"%":<1s}")

def main(*args, **kwargs):
    
    ui_clear()
    title(title=" AGILENT ACQUISITION ")
    t = 0
    dt = 0.1
    k = 0
    while True:
        for i in range(305, 310):
            right(5)
            hrow({"CH":"<3s", i:"<5d", cos(t+i)*1000:"<+8.1f", "mV":"<5s"})
        
        k+=1
        t+=dt
        progress_bar(t%10.0/10.0)
        time.sleep(dt)
        move(2,0)


if __name__ == "__main__":
    
    if platform.platform().lower() == "windows":
        os.system("")

    main()
