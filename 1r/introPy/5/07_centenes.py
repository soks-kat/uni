def main(n):
    if n<100:
        return 0
    txt=str(n)
    c=txt[len(txt)-3]
    return c

n=int(input())

print(f"Les centenes del nombre {n} són {main(n)}")