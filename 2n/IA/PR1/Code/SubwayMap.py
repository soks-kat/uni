# _________________________________________________________________________________________
# Intel.ligencia Artificial
# Curs 2023 - 2024
# Universitat Autonoma de Barcelona
# _________________________________________________________________________________________

from typing import TypedDict, override
from numpy import generic


class Station(TypedDict):
    name: str
    line: int
    x: float
    y: float
    velocity: float

class Map:
    """
    A class for keeping all the data regarding stations and their connections

    self.stations: is a dictionary of dictionary with the format of
            {station_id: {"name": name_value, "line": line_value, ...}

    self.connections: is a dictionary of dictionary holding all the connection information with the format of
            {
                station_1 : {first_connection_to_station_1: cost_1_1, second_connection_to_station_1: cost_1_2}
                station_2 : {first_connection_to_station_2: cost_2_1, second_connection_to_station_1: cost_2_2}
                ....
                cost being time
            }
    """

    def __init__(self):
        self.stations: dict[int, Station] = {}
        self.connections: dict[int, dict[int, float]] = {}
        self.velocity: dict[int, float] = {}

    def add_station(self, id: int, name: str, line: str, x: float, y: float):
        self.stations[id] = {'name': name, 'line': int(line), 'x': x, 'y': y, 'velocity': -1}

    def add_connection(self, connections: dict[int, dict[int, float]]):
        self.connections = connections

    def combine_dicts(self):
        for k, v in self.stations.items():
            v.update({'velocity': self.velocity[v['line']]})

    def add_velocity(self, velocities: list[float]):
        self.velocity = {ix + 1: v for ix, v in enumerate(velocities)}
        self.combine_dicts()


class Path:
    """
    A class for keeping the route information from starting station to expanded station.
    Usage:
        # path is initialized with starting station number 2
        # >>> path = Path(2)
        # Station 5 is added to the self.route
        # >>> path.add_route(5)
        # Assume the cost from station 2 to station 5 is 10, we updated the path's cost
        # >>> path.update_g(10)
        # You can reach the last and penultimate station of a path
        # >>> path.last, path.penultimate
    """

    def __init__(self, route: list[int] | int, cost = 0):
        self.route: list[int]
        if type(route) is list:
            self.route = route
        else:
            self.route = [route]

        self.head: int = self.route[0]
        self.last: int = self.route[-1]
        if len(self.route) >= 2:
            self.penultimate: int = self.route[-2]
        # Real cost
        self.g: float = cost
        # Heuristic cost
        self.h: float = 0
        # Combination of the two
        self.f: float = 0

    @override
    def __repr__(self) -> str:
        return f"P({list(map(int, self.route))}, {self.g}, {self.h}, {self.f})"

    def __eq__(self, other):
        if other is not None:
            return self.route == other.route

    def update_h(self, h: float):
        self.h = h

    def update_g(self, g: float):
        self.g += g

    def update_f(self):
        self.f = self.g + self.h

    def add_route(self, child: int):
        # Adding a new station to the route list
        self.route.append(child)
        self.penultimate = self.route[-2]
        self.last = self.route[-1]
