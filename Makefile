CC=g++
CFLAGS=-c -Wall
LDFLAGS=
SOURCES=main.cpp calculator.cpp
OBJECTS=$(SOURCES:.cpp=.o)
EXECUTABLE=calculator_app
LIBRARY=libcalculator.a

all: $(SOURCES) $(EXECUTABLE)

$(EXECUTABLE): $(OBJECTS) $(LIBRARY)
	$(CC) $(LDFLAGS) main.o -L. -lcalculator -o $@

$(LIBRARY): calculator.o
	ar rcs $@ $<

.cpp.o:
	$(CC) $(CFLAGS) $< -o $@

clean:
	rm -rf *.o $(EXECUTABLE) $(LIBRARY)

