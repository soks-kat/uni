import math

class Point:
    def __init__ (self, x, y):
        self.x=x
        self.y=y

    def __str__ (self):
        return f"({self.x},{self.y})"

    def distance(self, other):
        return math.sqrt((self.x-other.x)**2+(self.y-other.y)**2)

    def distance_origin(self):
        o=Point(0,0)
        return self.distance(o)

    def midpoint(self, other):
        nx=(self.x+other.x)/2
        ny=(self.y+other.y)/2
        return Point(nx,ny)        
    
    def slope(self, other):
        return (self.y-other.y)/(self.x-other.x)
