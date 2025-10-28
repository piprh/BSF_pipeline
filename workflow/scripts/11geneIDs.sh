cut -d';' -f 2 pbs100k001perc.intersect  | cut -d':' -f 2| sort | uniq > IDs1perc
cut -d';' -f 2 pbs100k001permill.intersect  | cut -d':' -f 2| sort | uniq > IDs1permill
