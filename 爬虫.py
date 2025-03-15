import tkinter as tk
from tkinter import messagebox
import requests
from bs4 import BeautifulSoup
from docx import Document
from docx.shared import Pt
from docx.enum.text import WD_ALIGN_PARAGRAPH

class WebScraperApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Web Scraper App")

        # 创建输入框
        self.label = tk.Label(root, text="请输入搜索内容:")
        self.label.pack(pady=10)
        self.entry = tk.Entry(root, width=50)
        self.entry.pack(pady=10)

        # 创建按钮
        self.search_button = tk.Button(root, text="搜索并生成Word文档", command=self.search_and_save)
        self.search_button.pack(pady=20)

    def search_and_save(self):
        query = self.entry.get()
        if not query:
            messagebox.showwarning("警告", "请输入搜索内容！")
            return

        try:
            # 搜索并获取网页内容
            url = f"https://www.baidu.com/s?wd={query}"
            response = requests.get(url)
            response.raise_for_status()
            soup = BeautifulSoup(response.text, "html.parser")

            # 提取搜索结果
            results = []
            for item in soup.find_all("div", class_="result"):
                link = item.find("a")
                if link:
                    title = link.get("title")
                    href = link.get("href")
                    results.append((title, href))

            # 保存到Word文档
            doc = Document()
            doc.add_heading(f"搜索结果：{query}", level=1)
            for title, link in results:
                p = doc.add_paragraph()
                p.add_run(title).bold = True
                p.add_run(f" - {link}")
            doc.save(f"{query}_results.docx")

            messagebox.showinfo("成功", "搜索结果已保存到Word文档！")
        except Exception as e:
            messagebox.showerror("错误", f"发生错误：{e}")

if __name__ == "__main__":
    root = tk.Tk()
    app = WebScraperApp(root)
    root.mainloop()