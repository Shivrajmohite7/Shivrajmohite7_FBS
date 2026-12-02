
# single inheritance

class Car:
    def __init__(self,brand,type):
        self.__brand=brand
        self.__type=type
    
    def getBrand(self):
        return self.__brand
    def gettype(self):
        return self.__type
    def setBrand(self,brand):
        self.__brand=brand
    def setType(self,type):
        self.__type=type
        
class Bmw(Car):
    def __init__(self, brand, type,color):
        super().__init__(brand, type)
        self.__color=color
    def getColor(self):
        return self.__color
    def setColor(self,color):
        self.__color=color
    
    def __str__(self):
        return(f"Car Brand Is {self.getBrand()} And Has {self.gettype()} Type With {self.getColor()} Color")

x=Bmw("BMW","Sports","Black")
print(x)
