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


class Rectangle:
    def __init__(self,origin,width,height):
        self.origin=origin
        self.width=width
        self.height=height

    def area(self):
        return self.width*self.height
    
    def perimeter(self):
        return 2*(self.width+self.height)

    def is_square(self):
        return self.width==self.height

    def zoom(self,k):
        origin=Point(0,0)
        return Rectangle(origin,self.width*k, self.height*k)

    def move(self, x, y):
        origin=Point(self.origin.x+x,self.origin.y+y)
        return Rectangle(origin,self.width,self.height)
    
    def get_vertex (self):
        return [
            self.origin, 
            Point(self.width+self.origin.x,self.origin.y), 
            Point(self.width+self.origin.x,self.height+self.origin.y), 
            Point(self.origin.x,self.height+self.origin.y)
        ]

    def contains(self, point):
        verteces=self.get_vertex()
        return (
             verteces[0].x <= point.x and
             verteces[2].x >= point.x and
             verteces[0].y <= point.y and
             verteces[2].y >= point.y 
        )
    
    def overlap(self, other):
        overteces=other.get_vertex()
        sverteces=self.get_vertex()
        # num=0
        # included=[0,0,0,0]
        # i=0

        # while i<3:
        #     if self.contains(verteces[i]):   
        #         included[i]+=1
        #         num+=0
        #     i+=1

        # if num==0:
        #     if other.contains(self.get_vertex()):
        #         return self
        #     return False
        
        norigin=Point( 
            max(overteces[0].x,sverteces[0].x) ,
            max(overteces[0].y,sverteces[0].y) 
            )
        nwidth=min(overteces[1].x,sverteces[1].x)-norigin.x
        nheight=min(overteces[2].y,sverteces[2].y)-norigin.y
        
        if nwidth<=0 and nheight<=0:
            return False
        return Rectangle(norigin,nwidth,nheight)