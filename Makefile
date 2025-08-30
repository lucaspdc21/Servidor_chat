CXX = g++

# Nome do executável final
TARGET = chat_server

# -Wall: Habilita a maioria dos avisos de compilação.
# -Wextra: Avisos adicionais que o -Wall não cobre.
# -O2: Otimiza o código para melhor desempenho.
# -pthread: Necessário para compilação e link com a biblioteca de threads (pthreads),
#           que é uma dependência do Boost.Thread.
CXXFLAGS = -Wall -Wextra -std=c++17 -O2 -pthread

LDFLAGS = -lboost_system -lboost_thread -lpthread


# Diretórios
SRC_DIR = src
OBJ_DIR = build
BIN_DIR = bin

# Todos os arquivos .cpp
SRCS := $(shell find $(SRC_DIR) -name "*.cpp")

# Gera o nome dos arquivos .o de cada arquivo .cpp
OBJS := $(patsubst $(SRC_DIR)/%.cpp,$(OBJ_DIR)/%.o,$(SRCS))


.PHONY: all
all: $(BIN_DIR)/$(TARGET)

# Regra para criar o executável
$(BIN_DIR)/$(TARGET): $(OBJS)
	@echo "LN -> Linking para criar o executável: $@"
	@mkdir -p $(BIN_DIR)
	$(CXX) $(OBJS) -o $@ $(LDFLAGS)
	@echo "++ Sucesso! Executável criado em: $@"

# Compila os arquivos .cpp em .o
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp
	@echo "CC -> Compilando: $<"
	@mkdir -p $(@D) # Cria o diretório do arquivo objeto, se não existir
	$(CXX) $(CXXFLAGS) -c $< -o $@

.PHONY: clean
clean:
	@echo "RM -> Removendo diretórios build/ e bin/"
	@rm -rf $(OBJ_DIR) $(BIN_DIR)

.PHONY: run
run: all
	@echo "RUN -> Executando o servidor..."
	./$(BIN_DIR)/$(TARGET)