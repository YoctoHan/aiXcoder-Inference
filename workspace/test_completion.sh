# curl http://127.0.0.1:30000/v1/completions \
#     -H "Content-Type: application/json" \
#     -d '{
#         "model": "aixcoder_7b_base",
#         "prompt": "<fim_prefix>//Path:test.py\n//this.result=num1+num2\r\n//}\n//test.ts\nclassCalculator{\r\nprivateresult:number;\r\n\r\nconstructor(){\r\nthis.result=0;\r\n}\r\n\r\nadd(number:number):Calculator{\r\nthis.result+=number;\r\nreturnthis;\r\n}\r\n\r\ndivider(number:number){\r\nthis.result=this.result/number;\r\nreturnthis;\r\n}\r\n\r\nplus(num:number){\r\n//乘以num\r\nthis.result=this.result*=num;\r\n}\r\n\r\nsubtract(num:number){\r\nthis.result=this.result-num;\r\nreturnthis;\r\n}\r\n\r\naddTwoValues(num1,num2){\r\nthis.result=num1+num2;\r\nreturnthis;\r\n}\r\n\r\nminusTwoValues(num1,num2){\r\nthis.result=num1<fim_middle>\r\n}\r\n\r\n}\r\n\r\nexportdefaultCalculator;<fim_suffix>",
#         "max_tokens": 50,
#         "temperature": 0
#     }'

# curl http://127.0.0.1:8004/v1/completions \
#     -H "Content-Type: application/json" \
#     -d '{
#         "model": "aixcoder_7b_base",
#         "prompt": "<fim_prefix>//Path:test.py\ndef add(a, b):\n    return a <fim_middle> b<fim_suffix>",
#         "max_tokens": 50,
#         "temperature": 0
#     }'

# curl http://127.0.0.1:8004/v1/completions \
#     -H "Content-Type: application/json" \
#     -d '{
#         "model": "aixcoder_7b_base",
#         "prompt": "<fim_prefix>def add(a, b):\n    return a <fim_middle> b<fim_suffix>",
#         "max_tokens": 50,
#         "temperature": 0
#     }'

curl http://127.0.0.1:8004/v1/completions \
    -H "Content-Type: application/json" \
    -d '{
        "model": "aixcoder_7b_base",
        "prompt": "<fim_prefix>// Path: test1.cpp\n// #include <iostream>\n// int main() {\n// std::cout << \"Hello, World!\" << std::endl;\n// return 0;\n// }\n// Path: test2.cpp\n// #include <iostream>\n// int main() {\n// std::cout << \"Hello, World!\" << std::endl;\n// return 0;\n// }\n// Path: test3.cpp\n// #include <iostream>\n// int main() {\n// std::cout << \"Hello, World!\" << std::endl;\n// return 0;\n// }\n// test.js\n .replace('YYYY', year)\n .replace('MM', month)\n .replace('DD', day)\n .replace('HH', hours)\n .replace('mm', minutes)\n .replace('ss', seconds);\n }\n // ..................\n getDate() {\n return this.date.getDate();\n }\n\n // .....................1-12...\n getMonth() {\n return this.date.getMonth() + 1;\n }\n\n // ..................\n getYear() {\n return this.date.getFullYear();\n }\n\n // ..................\n getHours() {\n return this.date.getHours();\n }\n}\n\nclass Calculator {\n constructor() {\n this.result = 0;\n }\n\n add(number) {\n this.result += number;\n return this;\n }\n\n\n\n\n\n\n\n\n subtract(number) {\n this.result -= number;\n return this;\n\n }\n await\n\n multiply(number) {\n this.result *= number;\n <fim_suffix>\n return this;\n } \n\n divide(number) {\n if (number === 0) {\n throw new Error(\"Cannot divide by zero\");\n\n }\n\n this.result /= number;\n \n return this;\n }\n\n getResult() {\n return this.result;\n }\n\n reset() {\n this.result = 0;\n return this;\n }\n}\n\nclass DateTimePart2 {\n\n // ...............\n getDayOfWeek() {\n const days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];\n return days[this.date.getDay()];\n}\n<fim_middle>",
        "max_tokens": 50,
        "temperature": 0
    }'
