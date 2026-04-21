# This file contains all the required routines to make an A* search algorithm.
#
__author__ = '1752407'
# _________________________________________________________________________________________
# Intel.ligencia Artificial
# Curs 2023 - 2024
# Universitat Autonoma de Barcelona
# _______________________________________________________________________________________

from SubwayMap import *
from utils import *
import os
import math
import copy


def expand(path: Path, map: Map) -> list[Path]:
    """
     It expands a SINGLE station and returns the list of class Path.
     Format of the parameter is:
        Args:
            path (object of Path class): Specific path to be expanded
            map (object of Map class):: All the information needed to expand the node
        Returns:
            path_list (list): List of paths that are connected to the given path.
    """
    path_list: list[Path] = []

    for station in map.connections[path.last]:
        c_path = copy.deepcopy(path)
        c_path.add_route(station)
        path_list.append(c_path)

    return path_list


def remove_cycles(path_list: list[Path]) -> list[Path]:
    """
     It removes from path_list the set of paths that include some cycles in their path.
     Format of the parameter is:
        Args:
            path_list (LIST of Path Class): Expanded paths
        Returns:
            path_list (list): Expanded paths without cycles.
    """
    clean_paths: list[Path] = []
    for path in path_list:
        end = path.last
        if end not in path.route[:-1]:
            clean_paths.append(path)

    return clean_paths


def insert_depth_first_search(new_paths: list[Path], list_of_paths: list[Path]) -> list[Path]:
    """
     expand_paths is inserted to the list_of_path according to DEPTH FIRST SEARCH algorithm
     Format of the parameter is:
        Args:
            expand_paths (LIST of Path Class): Expanded paths
            list_of_path (LIST of Path Class): The paths to be visited
        Returns:
            list_of_path (LIST of Path Class): List of Paths where Expanded Path is inserted
    """
    
    return new_paths + list_of_paths


def depth_first_search(origin_id: int, destination_id: int, map: Map) -> Path:
    """
     Depth First Search algorithm
     Format of the parameter is:
        Args:
            origin_id (int): Starting station id
            destination_id (int): Final station id
            map (object of Map class): All the map information
        Returns:
            list_of_path[0] (Path Class): the route that goes from origin_id to destination_id
    """
    op: Path = Path(origin_id)
    paths: list[Path] = [op]

    while paths[0].last != destination_id:
        path = paths.pop(0)
        children = expand(path, map)
        children = remove_cycles(children)
        paths = insert_depth_first_search(children, paths)

    return paths[0]


def insert_breadth_first_search(new_paths: list[Path], list_of_paths: list[Path]) -> list[Path]:
    """
        expand_paths is inserted to the list_of_path according to BREADTH FIRST SEARCH algorithm
        Format of the parameter is:
           Args:
               expand_paths (LIST of Path Class): Expanded paths
               list_of_path (LIST of Path Class): The paths to be visited
           Returns:
               list_of_path (LIST of Path Class): List of Paths where Expanded Path is inserted
    """
    for new_path in new_paths:
        list_of_paths.append(new_path)
    
    return list_of_paths


def breadth_first_search(origin_id: int, destination_id: int, map: Map) -> Path | None:
    """
     Breadth First Search algorithm
     Format of the parameter is:
        Args:
            origin_id (int): Starting station id
            destination_id (int): Final station id
            map (object of Map class): All the map information
        Returns:
            list_of_path[0] (Path Class): The route that goes from origin_id to destination_id
    """
    op: Path = Path(origin_id)
    paths: list[Path] = [op]

    while len(paths) != 0 and paths[0].last != destination_id:
        path = paths.pop(0)
        children = expand(path, map)
        children = remove_cycles(children)
        paths = insert_breadth_first_search(children, paths)

    if len(paths) == 0:
        return None

    return paths[0]


def calculate_cost(expand_paths: list[Path], map: Map, type_preference: int=0) -> list[Path]:
    """
         Calculate the cost according to type preference
         Format of the parameter is:
            Args:
                expand_paths (LIST of Paths Class): Expanded paths
                map (object of Map class): All the map information
                type_preference: INTEGER Value to indicate the preference selected:
                                0 - Adjacency
                                1 - minimum Time
                                2 - minimum Distance
                                3 - minimum Transfers
            Returns:
                expand_paths (LIST of Paths): Expanded path with updated cost
    """
    child: Station
    parent: Station
    parent_idx: int
    child_idx: int
    time: float
    match type_preference:
        case 0:
            for path in expand_paths:
                path.update_g(1)

        case 1:
            for path in expand_paths:
                parent_idx = path.penultimate
                child_idx = path.last

                time = map.connections[parent_idx][child_idx]
                path.update_g(time)

        case 2:
            for path in expand_paths:
                parent_idx = path.penultimate
                child_idx = path.last
                child = map.stations[child_idx]
                parent = map.stations[parent_idx]

                distance: float
                if parent['name'] == child['name'] and parent['line'] != child['line']:
                    distance = euclidean_dist((parent['x'], parent['y']), (child['x'], child['y']))
                    path.update_g(distance)

                else:
                    time = map.connections[parent_idx][child_idx]
                    distance = time * parent['velocity']
                    path.update_g(distance)

        case 3:
            for path in expand_paths:
                parent = map.stations[path.penultimate]
                child = map.stations[path.last]

                if (parent['line'] != child['line']):
                    path.update_g(1)

        case _:
            pass

    return expand_paths


def insert_cost(expand_paths: list[Path], list_of_path: list[Path]) -> list[Path]:
    """
        expand_paths is inserted to the list_of_path according to COST VALUE
        Format of the parameter is:
           Args:
               expand_paths (LIST of Path Class): Expanded paths
               list_of_path (LIST of Path Class): The paths to be visited
           Returns:
               list_of_path (LIST of Path Class): List of Paths where expanded_path is inserted according to cost
    """
    new_list: list[Path] = list_of_path + expand_paths
    return sorted(new_list, key = lambda x: x.g)


def uniform_cost_search(origin_id: int, destination_id: int, map: Map, type_preference: int=0) -> Path | None:
    """
     Uniform Cost Search algorithm
     Format of the parameter is:
        Args:
            origin_id (int): Starting station id
            destination_id (int): Final station id
            map (object of Map class): All the map information
            type_preference: INTEGER Value to indicate the preference selected:
                            0 - Adjacency
                            1 - minimum Time
                            2 - minimum Distance
                            3 - minimum Transfers
        Returns:
            list_of_path[0] (Path Class): The route that goes from origin_id to destination_id
    """
    op: Path = Path(origin_id)
    paths: list[Path] = [op]

    while len(paths) != 0 and paths[0].last != destination_id:
        path = paths.pop(0)
        children = expand(path, map)
        children = remove_cycles(children)
        children = calculate_cost(children, map, type_preference)
        # if type_preference == 2:
        #     print(f"{path.g} -> {[float(child.g) for child in children]}")
        paths = insert_cost(children, paths)

    if len(paths) == 0:
        return None

    # print(f"{type_preference} - {paths[0]}")
    return paths[0]


def calculate_heuristics(expand_paths: list[Path], map: Map, destination_id: int, type_preference: int=0):
    """
     Calculate and UPDATE the heuristics of a path according to type preference
     WARNING: In calculate_cost, we didn't update the cost of the path inside the function
              for the reasons which will be clear when you code Astar (HINT: check remove_redundant_paths() function).
     Format of the parameter is:
        Args:
            expand_paths (LIST of Path Class): Expanded paths
            map (object of Map class): All the map information
            destination_id (int): Final station id
            type_preference: INTEGER Value to indicate the preference selected:
                            0 - Adjacency
                            1 - minimum Time
                            2 - minimum Distance
                            3 - minimum Transfers
        Returns:
            expand_paths (LIST of Path Class): Expanded paths with updated heuristics
    """
    distance: float
    current: Station
    destination: Station
    match type_preference:
        case 0:
            for path in expand_paths:
                if path.last == destination_id:
                    path.update_h(0)
                else:
                    path.update_h(1)

        case 1:
            for path in expand_paths:
                current = map.stations[path.last]
                destination = map.stations[destination_id]
                distance = euclidean_dist((current['x'], current['y']), (destination['x'], destination['y']))

                max_velocity: float = max(map.velocity.values())
                path.update_h(distance/max_velocity)

        case 2:
            for path in expand_paths:
                current = map.stations[path.last]
                destination = map.stations[destination_id]
                distance = euclidean_dist((current['x'], current['y']), (destination['x'], destination['y']))

                path.update_h(distance)

        case 3:
            for path in expand_paths:
                current = map.stations[path.last]
                destination = map.stations[destination_id]

                if current['line'] != destination['line']:
                    path.update_h(1)

        case _:
            pass

    return expand_paths


def update_f(expand_paths: list[Path]) -> list[Path]:
    """
      Update the f of a path
      Format of the parameter is:
         Args:
             expand_paths (LIST of Path Class): Expanded paths
         Returns:
             expand_paths (LIST of Path Class): Expanded paths with updated costs
    """
    for path in expand_paths:
        path.update_f()

    return expand_paths


def remove_redundant_paths(expand_path: list[Path], list_of_path: list[Path], visited_stations_cost: dict[int, float]) -> tuple[list[Path], list[Path], dict[int, float]]:
    """
      It removes the Redundant Paths. They are not optimal solution!
      If a station is visited and have a lower g-cost at this moment, we should remove this path.
      Format of the parameter is:
         Args:
             expand_paths (LIST of Path Class): Expanded paths
             list_of_path (LIST of Path Class): All the paths to be expanded
             visited_stations_cost (dict): All visited stations cost
         Returns:
             new_paths (LIST of Path Class): Expanded paths without redundant paths
             list_of_path (LIST of Path Class): list_of_path without redundant paths
             visited_stations_cost (dict): Updated visited stations cost
    """
    new_paths: list[Path] = []

    for new in expand_path:
        new_id = new.last

        # print(new_id)
        # print(visited_stations_cost.keys())
        if new_id in visited_stations_cost.keys():
            if new.g < visited_stations_cost[new_id]:
                visited_stations_cost[new_id] = new.g
                new_paths.append(new)

                for path in list_of_path:
                    path_id = path.last

                    if new_id == path_id:
                        list_of_path.remove(path)
        else:
            visited_stations_cost[new_id] = new.g
            new_paths.append(new)

    return (new_paths, list_of_path, visited_stations_cost)


def insert_cost_f(expand_paths: list[Path], list_of_path: list[Path]) -> list[Path]:
    """
        expand_paths is inserted to the list_of_path according to f VALUE
        Format of the parameter is:
           Args:
               expand_paths (LIST of Path Class): Expanded paths
               list_of_path (LIST of Path Class): The paths to be visited
           Returns:
               list_of_path (LIST of Path Class): List of Paths where expanded_path is inserted according to f
    """
    new_list: list[Path] = list_of_path + expand_paths
    return sorted(new_list, key = lambda x: x.f)


def distance_to_stations(coord: list[float], map: Map) -> dict[int, float]:
    """
        From coordinates, it computes the distance to all stations in map.
        Format of the parameter is:
        Args:
            coord (list): Two REAL values, which refer to the coordinates of a point in the city.
            map (object of Map class): All the map information
        Returns:
            (dict): Dictionary containing as keys, all the Indexes of all the stations in the map, and as values, the
            distance between each station and the coord point
    """
    distances: dict[int, float] = {}
    for station, info in map.stations.items():
        distance = math.sqrt((info['x'] - coord[0])**2 + (info['y'] - coord[1])**2)
        distances[station] = distance

    sorted_dic = {k: v for k, v in sorted(distances.items(), key=lambda item: item[1])}

    return sorted_dic

def Astar(origin_id: int, destination_id: int, map: Map, type_preference: int=0):
    """
     A* Search algorithm
     Format of the parameter is:
        Args:
            origin_id (int): Starting station id
            destination_id (int): Final station id
            map (object of Map class): All the map information
            type_preference: INTEGER Value to indicate the preference selected:
                            0 - Adjacency
                            1 - minimum Time
                            2 - minimum Distance
                            3 - minimum Transfers
        Returns:
            list_of_path[0] (Path Class): The route that goes from origin_id to destination_id
    """
    op: Path = Path(origin_id)
    paths: list[Path] = [op]
    visited_costs: dict[int, float] = {}

    while len(paths) != 0 and paths[0].last != destination_id:
        path = paths.pop(0)
        children = expand(path, map)
        children = remove_cycles(children)
        children = calculate_cost(children, map, type_preference)
        children, paths, visited_costs = remove_redundant_paths(children, paths, visited_costs)
        children = calculate_heuristics(children, map, destination_id)
        children = update_f(children)
        # if type_preference == 2:
        #     print(f"{path.g} -> {[float(child.g) for child in children]}")
        paths = insert_cost_f(children, paths)

    if len(paths) == 0:
        return None

    # print(f"{type_preference} - {paths[0]}")
    return paths[0]


def Astar_improved(origin_coord: tuple[float, float], destination_coord: tuple[float, float], map: Map):
    """
     A* Search algorithm
     Format of the parameter is:
        Args:
            origin_coord (list): Two REAL values, which refer to the coordinates of the starting position
            destination_coord (list): Two REAL values, which refer to the coordinates of the final position
            map (object of Map class): All the map information

        Returns:
            list_of_path[0] (Path Class): The route that goes from origin_coord to destination_coord
    """
    map = copy.deepcopy(map)
    map.add_station(0, 'Origin', "-1", origin_coord[0], origin_coord[1])
    map.add_station(-1, 'Destination', "-1", destination_coord[0], destination_coord[1])
    map.stations[0]['velocity'] = 5
    map.stations[-1]['velocity'] = 5
    map.connections[0] = {}

    for id, data in map.stations.items():
        if id != 0:
            map.connections[0][id] = euclidean_dist(origin_coord, (data['x'], data['y']))/5
        if id != -1: 
            map.connections[id][-1] = euclidean_dist((data['x'], data['y']), origin_coord)/5

    return Astar(0, -1, map, 1)
