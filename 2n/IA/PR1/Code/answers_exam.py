from SearchAlgorithm import *
from SubwayMap import *
from utils import *
import os


if __name__ == "__main__":
    ROOT_FOLDER = '../CityInformation/Barcelona_City/'
    map = read_station_information(os.path.join(ROOT_FOLDER, 'Stations.txt'))
    connections = read_cost_table(os.path.join(ROOT_FOLDER, 'Time.txt'))
    map.add_connection(connections)

    infoVelocity = read_information(os.path.join(ROOT_FOLDER, 'InfoVelocity.txt'))
    map.add_velocity(infoVelocity)

    ### BELOW HERE YOU CAN CALL ANY FUNCTION THAT yoU HAVE PROGRAMED TO ANSWER THE QUESTIONS OF THE EXAM ###
    ### this code is just for you, you won't have to upload it after the exam ###

    # this is an example of how to call some of the functions that you have programed
    
    # example_path = uniform_cost_search(23, 1, map, 1)
    # print_list_of_path_with_cost([example_path])
    #
    # distance = distance_to_stations([59, 155], map)
    # print(sorted(distance.items(), key= lambda x: x[1]))
    #
    # print(map.stations[6])
    # print(remove_cycles([Path(x) for x in [[1, 6, 4, 7, 2], [1, 6, 4, 7, 3], [1, 6, 4, 7, 1], [1, 6, 4, 7, 6], [1, 6, 4, 7, 5]]]))
    # print(breadth_first_search(7, 2, map))
    # print(calculate_cost([Path([15, 14, 13, 12, 11, 18])], map, 2))
    # print(calculate_heuristics([Path([9, 8])],map, 14, 1))
    # priint(calculate_gcc)

    path = calculate_cost([Path([1, 7, 8, 9])], map, 1)
    path = calculate_heuristics(path, map, 6, 1)
    print(update_f(path))
    
    # wa = [Path(x, y) for x, y in [([5, 8, 3],2.5), ([5, 8, 6], 4.5), ([5, 8, 1], 2.1), ([5, 8, 4],2)]]
    #
    # print(remove_redundant_paths(wa, [Path(x) for x in [[5, 1, 6], [5, 3], [5, 1, 7, 2], [5, 1, 7, 9]]], {1: 1.0, 8: 1.5, 3: 4.0, 6: 2.0, 7: 1.1, 2: 3.1, 9: 2.6}))

    # print(Astar(20, 10, map, 3))

    # print(Astar(15, 23, map, 1))
