import math
from typing import List

class Point:
    def __init__ (self, x: int, y: int):
        self.x=x
        self.y=y

    def __str__ (self):
        return f"({self.x},{self.y})"

    def distance(self, other):
        return math.sqrt((self.x-other.x)**2+(self.y-other.y)**2)

class Poligon:
    def __init__(self, vertex: List[Point]) -> None:
        assert ( len(vertex) >= 3 ), "Nombre de vertex inferor a 3"
        self.vertex = vertex

    def __str__(self) -> str:
        return f"<{''.join(list(map(str, self.vertex)))}>"

    def add_point(self, point: Point) -> None:
        self.vertex.append(point)

    def perimeter(self) -> float:
        perimeter = 0
        for i in range(len(self.vertex) -1):
            perimeter += self.vertex[i].distance(self.vertex[i + 1])
        perimeter += self.vertex[0].distance(self.vertex[len(self.vertex)])

        return perimeter

class Triangle (Poligon):
    def __init__(self, vertex) -> None:
        assert ( len(vertex) == 3 ), "Nombre de vertex diferent a 3"
        super().__init__(vertex)

    def area(self) -> float :
        a = self.vertex[0].distance(self.vertex[1])
        b = self.vertex[1].distance(self.vertex[2])
        c = self.vertex[2].distance(self.vertex[0])
        s = (a + b + c)/2

        return math.sqrt(s * (s-a)*(s-b)*(s-c))

    def add_point(self, point: Point) -> None:
        raise Exception("Un triangle te 3 vèrtex")

class Quadrilater (Poligon):
    def __init__(self, vertex) -> None:
        assert ( len(vertex) == 4 ), "Nombre de vertex diferent a 4"
        super().__init__(vertex)

    def area(self) -> float:
        a = self.vertex[0].distance(self.vertex[1])
        b = self.vertex[1].distance(self.vertex[2])
        c = self.vertex[2].distance(self.vertex[3])
        d = self.vertex[3].distance(self.vertex[0])
        d1 = self.vertex[0].distance(self.vertex[2])
        d2 = self.vertex[1].distance(self.vertex[3])

        return 1/4 * math.sqrt( (2*d1*d2)**2 - (b**2 + d**2 - a**2 - c**2) )

    def add_point(self, point: Point) -> None:
        raise Exception("Un quadrilàter té 4 vèrtex")
