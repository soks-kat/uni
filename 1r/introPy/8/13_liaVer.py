import math

class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __str__(self) -> str:
        return f"({self.x},{self.y})"
    
    def distance(self, other):
        return math.sqrt((self.x - other.x)**2 + (self.y - other.y)**2)
    
class Poligon:
    def __init__(self, vertex: list) -> None:
        assert len(vertex) > 2, "Nombre de vertex inferor a 3"
        self.vertex = vertex
    
    def __str__(self) -> str:
        return f"<{''.join(list(map(str, self.vertex)))}>"

    def add_point(self, point):
        self.vertex.append(vertex)

    def perimeter(self) -> float:
        perimeter = 0
        prevVertex = self.vertex[-1]
        for i in range(len(self.vertex)):
            vertex = self.vertex[i]
            perimeter += vertex.distance(prevVertex)
            prevVertex = vertex

        return perimeter
    
class Triangle(Poligon):
    def __init__(self, vertex: list) -> None:
        assert len(vertex) == 3, "Nombre de vertex diferent a 3"
        super().__init__(vertex)

    def area(self):
        a = self.vertex[0].distance(self.vertex[1])
        b = self.vertex[1].distance(self.vertex[2])
        c = self.vertex[2].distance(self.vertex[0])
        s = (a + b + c) / 2
        return math.sqrt(s * (s-a) * (s-b) * (s-c))
    
    def add_point(self, point):
        raise Exception("Un triangle te 3 vèrtex")

class Quadrilater(Poligon):
    def __init__(self, vertex: list) -> None:
        assert len(vertex) == 4, "Nombre de vertex diferent a 4"
        super().__init__(vertex)

    def area(self):
        t1 = Triangle([
            self.vertex[0],
            self.vertex[1],
            self.vertex[2],
        ])
        t2 = Triangle([
            self.vertex[0],
            self.vertex[2],
            self.vertex[3],
        ])
        return t1.area() + t2.area()

    def add_point(self, point):
        raise Exception("Un quadrilater te 4 vèrtex")
