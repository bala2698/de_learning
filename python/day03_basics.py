#%%

# 1 Ask for two numbers with input and print their sum and their product.

a= int(input("Enter Number 1:"))
b=int(input("Enter number 2:"))
print(a+b)
print(a*b)

#%%

# 3 Convert "1,200" to the number 1200.
c ="1,200"
print(int(c.replace(",","")))

#%%

# 4 Turn 135 minutes into 2 h 15 min.
f=135
print(f"{f//60} h {f%120} min")

#%%

# 5 Ask for a price and print it with 18% GST added.
price=float(input("price"))
print(price+(price*1.18))

# %%

# 6 Ask for a number and print "Even" or "Odd".

num=int(input("Enter a number"))
if num%2==0:
    print("Even")
else:
    print("odd")

# %%
print(int(9.99))
# %%
a="5"
b="8"
print(int(a)+int(b))
# %%
