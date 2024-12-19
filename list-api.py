import yaml
import csv
import json
from typing import Dict, List, Any

def main():
    # Read the bundled OpenAPI spec
    input_file = "openapi/bundled.yaml"
    output_file = "api_list.csv"
    
    with open(input_file, 'r') as f:
        spec = yaml.safe_load(f)
    
    # Prepare data for CSV
    rows = []
    
    for path, path_data in spec['paths'].items():
        for method, operation in path_data.items():
            if method.upper() not in ['GET', 'POST', 'PUT', 'DELETE', 'PATCH']:
                continue
                
            # Extract operation details
            summary = operation.get('summary', '')
            operation_id = operation.get('operationId', '')
            tags = ', '.join(operation.get('tags', []))
            
            # Extract parameters
            parameters = operation.get('parameters', [])            
            rows.append([
                tags,
                operation_id,
                summary,
                method.upper(),
                path
            ])
    
    # Write to CSV
    with open(output_file, 'w', newline='') as f:
        writer = csv.writer(f)
        writer.writerow([
            'Tags',
            'OperationId',
            'Summary',
            'Method',
            'Path'
        ])
        writer.writerows(rows)
    
    print(f"API documentation has been written to {output_file}")

if __name__ == "__main__":
    main()