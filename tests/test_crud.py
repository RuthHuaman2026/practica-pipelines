import crud
import os
import json

def setup_module(module):
    """Limpia el archivo JSON antes de las pruebas"""
    with open(crud.FILE_PATH, "w") as f:
        json.dump([], f)

def test_create_product():
    product = {"id": 1, "name": "Laptop", "price": 1200}
    result = crud.create_product(product)
    assert result["name"] == "Laptop" [cite: 130]

def test_read_products():
    products = crud.read_products()
    assert isinstance(products, list) [cite: 133]

def test_update_product():
    updated = crud.update_product(1, {"price": 1000})
    assert updated["price"] == 1000 [cite: 135]

def test_delete_product():
    result = crud.delete_product(1)
    assert result is True [cite: 138]