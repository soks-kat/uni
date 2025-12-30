def duesXifres(n):
    if n<10:
        return f"0{n}"
    return n

def incrementSegon(h,m,s):
    s = s + 1
    if s >= 60:
        s = 0
        m = m + 1 
        if m >= 60:
            m = 0
            h = h + 1
            if h == 24:
                h = 0
    return(h,m,s)

t = input()
h = int(t[:2])
m = int(t[3:5])
s = int(t[6:])

h=incrementSegon(h,m,s)[0]
m=incrementSegon(h,m,s)[1]
s=incrementSegon(h,m,s)[2]

print(f"{h:02}:{m:02}:{s:02}")

