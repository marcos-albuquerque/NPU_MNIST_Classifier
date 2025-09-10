import csv

def csv_to_verilog_txt(input_csv, output_txt):
    with open(input_csv, 'r') as csv_file:
        csv_reader = csv.reader(csv_file)
        
        with open(output_txt, 'w') as txt_file:
            for row in csv_reader:
                for value in row:
                    value = value.strip()
                    if value.isdigit():
                        hex_value = int(value)
                        txt_file.write(f"{hex_value:02X}\n")
                    else:
                        print(f"Warning: invalid value found: '{value}'")

    print(f"File converted to {output_txt} successfully!")

input_csv = 'mnist_data.csv'
output_txt = 'mnist_data_verilog.txt'

csv_to_verilog_txt(input_csv, output_txt)
