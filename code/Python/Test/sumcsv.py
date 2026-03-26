import sys
import csv

def sum(file_csv, column_key, column_val):
    final_dict = {}
    with open(file_csv, 'r') as file:
        reader = csv.DictReader(file)
        #for key in reader:
        dict_list = []
        for val in reader:
            dict_list.append(val)
        print(type(dict_list))
        print("\n")
        print(dict_list)
'''
       first_list = [reader[0]]
       for val, i in enumerate(first_list):
           if val == column_key:
               index_key = i
       for val2, i2 in enumerate(first_list):
           if val2 == column_val:
               index_val = i2

       if sys.argv[2] and sys.argv[3] not in first_list:

           for key in reader:

               for key2 in final_dict:
                   if key2[index_key] == key[index_key]:
                       int(final_dict[key2[1]]) += int(reader[key[index_val]])
                   else:
                       final_dict[reader[key[index_key]]] = reader[key[index_val]]
#                final_dict[reader[key]] = 0
#               final_dict[key] += reader[key]
#            elif isinstance(reader[key], list):
#                final_dict[key] = [x + reader[key] for x in reader[key]]
       else:
           return "Usage: python script_name.py <argument1> <argument2>"
       
   return final_dict
 '''   

    #column_data = f"{[row[column_name] for row in reader]},{[row[column_count] for row in reader]}"

file_csv = sys.argv[1]
column_key = sys.argv[2]
column_val = sys.argv[3]

if len(sys.argv) == 1:
   print("Usage: python script_name.py <argument1> <argument2>")
else:
   data = sum(file_csv, column_key, column_val)
   print(data) #python3 sumcsv.py your_csv_file.csv "Gender" "Count"
