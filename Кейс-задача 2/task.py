"""
Кейс-задача № 2
Демонстрация работы методов базового и производного классов.
"""


class Transport:
    """Базовый класс — транспорт."""

    def __init__(self, brand: str, speed: int):
        self.brand = brand
        self.speed = speed

    def move(self) -> str:
        return f"{self.brand} движется со скоростью {self.speed} км/ч"

    def stop(self) -> str:
        return f"{self.brand} остановился"

    def info(self) -> str:
        return f"Транспорт: {self.brand}, скорость: {self.speed} км/ч"


class Car(Transport):
    """Производный класс — автомобиль."""

    def __init__(self, brand: str, speed: int, fuel: str):
        super().__init__(brand, speed)
        self.fuel = fuel

    def move(self) -> str:
        return f"Автомобиль {self.brand} едет на {self.fuel}, {self.speed} км/ч"

    def refuel(self) -> str:
        return f"Автомобиль {self.brand} заправлен ({self.fuel})"


class Bicycle(Transport):
    """Производный класс — велосипед."""

    def __init__(self, brand: str, speed: int, gears: int):
        super().__init__(brand, speed)
        self.gears = gears

    def move(self) -> str:
        return f"Велосипед {self.brand} крутит педали, {self.speed} км/ч, передач: {self.gears}"

    def ring_bell(self) -> str:
        return f"Велосипед {self.brand}: дин-дон!"


def demo():
    print("=== Базовый класс Transport ===")
    bus = Transport("ЛиАЗ", 60)
    print(bus.info())
    print(bus.move())
    print(bus.stop())
    print()

    print("=== Производный класс Car ===")
    car = Car("Toyota", 120, "бензин")
    print(car.info())
    print(car.move())
    print(car.refuel())
    print(car.stop())
    print()

    print("=== Производный класс Bicycle ===")
    bike = Bicycle("Stels", 25, 21)
    print(bike.info())
    print(bike.move())
    print(bike.ring_bell())
    print(bike.stop())
    print()

    print("=== Полиморфизм: вызов move() для разных объектов ===")
    vehicles = [bus, car, bike]
    for vehicle in vehicles:
        print(vehicle.move())


if __name__ == "__main__":
    demo()
