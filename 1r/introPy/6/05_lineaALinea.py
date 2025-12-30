fn=input()
f=open(fn,"r")
#f= "hello everyone, you are stupid\n"
for l in f:
    words=0
    for i in range (len(l)-1):
        if l[i] != " " and (l[i+1] == " " or ord(l[i+1]) == 10):
            words+=1
    print(l[:-1],words)
