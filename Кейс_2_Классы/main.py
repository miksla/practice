# базовый класс
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        return "..."

    def info(self):
        return self.name + " говорит: " + self.speak()


# производный класс
class Dog(Animal):
    def speak(self):
        return "Гав"

    def fetch(self):
        return self.name + " принёс палку"


# производный класс
class Cat(Animal):
    def __init__(self, name, color):
        super().__init__(name)
        self.color = color

    def speak(self):
        return "Мяу"

    def info(self):
        return super().info() + ", цвет: " + self.color


animal = Animal("Животное")
dog = Dog("Шарик")
cat = Cat("Мурка", "серый")

print("Метод базового класса:")
print(animal.info())

print("Переопределённые методы производных классов:")
print(dog.info())
print(cat.info())

print("Собственный метод производного класса:")
print(dog.fetch())

print("Все объекты в одном списке:")
for x in [animal, dog, cat]:
    print(x.speak())
