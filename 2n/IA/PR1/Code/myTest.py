from SearchAlgorithm import (
    __author__, expand, calculate_cost, calculate_heuristics, remove_cycles, depth_first_search,
    breadth_first_search, uniform_cost_search, remove_redundant_paths, distance_to_stations, Astar, Astar_improved)
from SubwayMap import Path
from utils import print_list_of_path_with_cost, read_station_information, read_cost_table, read_information
import os

ROOT_FOLDER = '../CityInformation/Lyon_smallCity/'
map = read_station_information(os.path.join(ROOT_FOLDER, 'Stations.txt'))
connections = read_cost_table(os.path.join(ROOT_FOLDER, 'Time.txt'))
map.add_connection(connections)

info_velocity_clean = read_information(os.path.join(ROOT_FOLDER, 'InfoVelocity.txt'))
map.add_velocity(info_velocity_clean)

print(Astar_improved((80, 100), (100, 240), map))
