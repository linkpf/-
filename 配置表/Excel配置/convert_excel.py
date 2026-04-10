import os
import csv
from openpyxl import load_workbook

# 获取脚本所在目录
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

# 生成目录：脚本所在目录上一层/CSV配置
OUTPUT_DIR = os.path.join(os.path.dirname(SCRIPT_DIR), "CSV配置")

# 确保输出目录存在
if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)
    print(f"Created output directory: {OUTPUT_DIR}")

def xlsm_to_csv(xlsm_path):
    """将xlsm文件转换为csv文件"""
    try:
        # 加载工作簿
        wb = load_workbook(xlsm_path)
        
        # 获取文件名（不含扩展名）
        base_name = os.path.splitext(os.path.basename(xlsm_path))[0]
        
        # 遍历所有工作表
        for sheet_name in wb.sheetnames:
            ws = wb[sheet_name]
            
            # 生成csv文件名
            csv_filename = f"{base_name}.csv"
            csv_path = os.path.join(OUTPUT_DIR, csv_filename)
            
            # 写入csv文件
            with open(csv_path, 'w', newline='', encoding='utf-8-sig') as csv_file:
                writer = csv.writer(csv_file)
                
                # 写入表头和数据
                for row in ws.iter_rows(values_only=True):
                    # 过滤完全空行
                    if any(cell is not None for cell in row):
                        writer.writerow(row)
            
            print(f"Converted {base_name} - {sheet_name} to {csv_filename}")
    except Exception as e:
        print(f"Error converting {xlsm_path}: {e}")

def main():
    """主函数"""
    print("=" * 50)
    print("Excel to CSV Converter")
    print("=" * 50)
    
    # 查找所有xlsm文件
    xlsm_files = [f for f in os.listdir(SCRIPT_DIR) if f.endswith('.xlsm')]
    
    if not xlsm_files:
        print("No xlsm files found!")
        return
    
    print(f"Found {len(xlsm_files)} xlsm file(s):")
    for f in xlsm_files:
        print(f"  - {f}")
    
    print("\nConverting files...")
    
    # 转换每个xlsm文件
    for xlsm_file in xlsm_files:
        xlsm_path = os.path.join(SCRIPT_DIR, xlsm_file)
        xlsm_to_csv(xlsm_path)
    
    print("\n" + "=" * 50)
    print("Conversion completed!")
    print(f"Excel files: {SCRIPT_DIR}")
    print(f"CSV files: {OUTPUT_DIR}")
    print("=" * 50)

if __name__ == "__main__":
    main()