from flask import Flask, render_template

app = Flask(__name__, static_folder='static', template_folder='templates')

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/products')
def products():
    items = [
        {"name": "Laptop", "price": 700},
        {"name": "Headphones", "price": 120},
        {"name": "Smartwatch", "price": 250},
    ]
    return render_template('products.html', items=items)

@app.route('/cart')
def cart():
    return render_template('cart.html')

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
