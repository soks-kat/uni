import math

class Point:
    def __init__ (self, x, y):
        self.x=x
        self.y=y

    def get_x(self):
        return self.x
    def get_y(self):
        return self.y

    def set_x(self, x):
        self.x = x
    def set_y(self, y):
        self.y = y

    def __str__ (self):
        return f"({self.x},{self.y})"

    def distance(self, other):
        return math.sqrt((self.x-other.x)**2+(self.y-other.y)**2)

class Point3D(Point):
    def __init__(self, x, y, z):
        super().__init__(x, y)
        self.z = z

    def get_z(self):
        return self.z

    def set_z(self, z):
        self.z = z

    def __str__ (self):
        return f"({self.x},{self.y},{self.z})"
