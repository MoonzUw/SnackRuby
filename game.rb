LARGURA = 20
ALTURA  = 10

DIRECOES = {
  'w' => [0, -1],
  's' => [0, 1],
  'a' => [-1, 0],
  'd' => [1, 0]
}.freeze

cobra = [[10, 5], [9, 5], [8, 5]]
dir_atual = [1, 0]
comida = [15, 5]
pontos = 0
passos = 0

def desenhar(cobra, comida, pontos, passo)
  puts "\nPasso #{passo} | Pontos: #{pontos} | Legenda: O=cabeça o=corpo @=comida"
  puts '+' + ('-' * (LARGURA * 2)) + '+'
  (0...ALTURA).each do |y|
    linha = +'!'
    (0...LARGURA).each do |x|
      pos = [x, y]
      linha << if pos == cobra.first then 'O '
                 elsif cobra.include?(pos) then 'o '
                 elsif pos == comida then '@ '
                 else '  '
                 end
    end
    linha << '!'
    puts linha
  end
  puts '+' + ('-' * (LARGURA * 2)) + '+'
end

desenhar(cobra, comida, pontos, passos)

# Sequência que leva a cobra até ao @ em (15, 5) e depois vira para cima
sequencia = (ARGV.first || 'ddddddww').chars

sequencia.each do |cmd|
  nova_dir = DIRECOES[cmd]
  next unless nova_dir
  next if nova_dir[0] == -dir_atual[0] && nova_dir[1] == -dir_atual[1]

  dir_atual = nova_dir
  nova_cabeca = [cobra.first[0] + dir_atual[0], cobra.first[1] + dir_atual[1]]

  if nova_cabeca[0] < 0 || nova_cabeca[0] >= LARGURA ||
     nova_cabeca[1] < 0 || nova_cabeca[1] >= ALTURA ||
     cobra.include?(nova_cabeca)
    puts "GAME OVER! Pontos: #{pontos}"
    break
  end

  cobra.unshift(nova_cabeca)
  if nova_cabeca == comida
    pontos += 1
    livres = (0...ALTURA).flat_map { |y| (0...LARGURA).map { |x| [x, y] } } - cobra
    comida = livres.sample unless livres.empty?
  else
    cobra.pop
  end

  passos += 1
  desenhar(cobra, comida, pontos, passos)
end
