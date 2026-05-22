programa
{/*
   Gabriel Monteiro Silverio
   Jerusa Silvia de Souza

O aluno deverá implementar o JOGO DA VELHA, usando os conceitos de:

- Função
- Matriz

O programa deve exibir um menu com as opções de 

1 - Jogar
	
2 - Ver placar de vencedores X e O

3 - Sair do programa
*/
	//Variaveis globais
	inteiro placar1=0, placar2=0
	inteiro tabuleiro[3][3]

	funcao inteiro menuinicial(){
		//Decaração de variavel
		inteiro R
		
		faca{
			//Opisão 
			escreva("\nJogar(1)")
		
			escreva("\nVer Placar de Vencedor (2)")
		
			escreva("\nSair do Jogo(3)\n:")	
			leia(R)
		
			}enquanto(R<1 ou R>3)//Se não digita as opisão
		
			retorne R
		
		}

	funcao Jogar(){
		//Decaração de variaveis
		inteiro L=0,C=0,V=0,jogadas=0

		//Mostra o Vogo da velha
		 PreencherTabuleiro()
		 
		 EscrevaTabuleiro()
		 
		faca{
			
			//Da para coloca em uma fução separada
			 
			se(V==0){//Para jogado 1 não joga se o jogado 2 vese
				faca{
					//Para ele digita quan linha ele vai marca
					escreva("Jogador 1 - Digite uma linha (1 , 3):")
					leia(L)
					
					//Para fica deacodo com os os padão das matriz
					L--

					//Para ele digita quan colinha ele vai marca
					escreva("Jogador 1 - Digite uma Coluna (1 , 3) :")
					leia(C)
					
					//Para fica deacodo com os os padão das matriz
					C--
		
					}enquanto(L<0 ou L>2 ou C<0 ou C>2 ou tabuleiro[L][C]!=0)//Ser digita asima do 3 ou meno que 1 ou casa ocupada
				
				//Para regita na matiz
				tabuleiro[L][C]=1
				jogadas++
				
				//Para simpa a tela
				limpa()
				
				//Para escreve na tela
				EscrevaTabuleiro()

				//Para ve se e vitoria do jogado 1
				V=Verificarvitoria1()
			}


			se(V==0 e jogadas<9){//Para jogado 2 não joga se o jogado 1 vese ou se acabaram as casas
				faca{

					//Para ele digita quan linha ele vai marca
					escreva("Jogador 2 - Digite uma linha (1 , 3):")
					leia(L)
					
					//Para fica deacodo com os os padão das matriz
					L--

					//Para ele digita quan colinha ele vai marca
					escreva("Jogador 2 - Digite uma Coluna (1 , 3) :")
					leia(C)
					
					//Para fica deacodo com os os padão das matriz
					C--
		
					}enquanto(L<0 ou L>2 ou C<0 ou C>2 ou tabuleiro[L][C]!=0)//Ser digita asima do 3 ou meno que 1 ou casa ocupada

				//Para regita na matiz
				tabuleiro[L][C]=2
				jogadas++
				
				//Para simpa a tela
				limpa()
				
				//Para escreve na tela
				EscrevaTabuleiro()

				//Para ve se e vitoria do jogado 2
				V=Verificarvitoria2()
			}
		
			
		}enquanto(V==0 e jogadas<9)//PAra continua se de imprate
		
			se(V==1){

				//Mostra que o vensedo foi jogado 1
				escreva("\n\nVitoria do jogador 1")
				placar1++
			}
			senao se(V==2){
				//Mostra que o vensedo foi jogado 2	
				escreva("\n\nVitoria do jogador 2")
				placar2++
			}
			senao{
				//Empate
				escreva("\n\nEmpate!")
			}
		
		}
		
	//Para peenche toda com 0
	funcao  PreencherTabuleiro(){
		
		//Varial para controle de peemchimeto de matiz
		inteiro i,j

		
		para(i=0 ; i<3 ;i++){
			
			para(j=0 ; j<3 ;j++){
			//Para coloca os lemehtos na lilha e colinas	
			tabuleiro[i][j]=0
			
			
				}
			
			}
		
		}
		
	funcao EscrevaTabuleiro(){
		
		inteiro i,j
		
		para(i=0 ; i<3 ;i++){
			
			para(j=0 ; j<3 ;j++){
				//Escreve os elemetos
				escreva(tabuleiro[i][j]," ")
			
				}
			//pula um alinha
			escreva("\n")
			}
		
		
		}	
		
	funcao inteiro Verificarvitoria1(){
		inteiro V=0
			//Vitorias por linhas
			se(tabuleiro[0][0]==1 e tabuleiro[0][1]==1 e tabuleiro[0][2]==1){
				V=1
			
			}senao se(tabuleiro[1][0]==1 e tabuleiro[1][1]==1 e tabuleiro[1][2]==1){
				V=1
				
				}
			senao se(tabuleiro[2][0]==1 e tabuleiro[2][1]==1 e tabuleiro[2][2]==1){
				V=1
				
				}

			//Vitorias por colunas
			senao se(tabuleiro[0][0]==1 e tabuleiro[1][0]==1 e tabuleiro[2][0]==1){
				V=1
				
				}
			senao se(tabuleiro[0][1]==1 e tabuleiro[1][1]==1 e tabuleiro[2][1]==1){
				V=1
			}
			senao se(tabuleiro[0][2]==1 e tabuleiro[1][2]==1 e tabuleiro[2][2]==1){
				V=1
			}

			//Vitorias Por diagonal
			senao se(tabuleiro[0][0]==1 e tabuleiro[1][1]==1 e tabuleiro[2][2]==1){
				V=1
			}
			senao se(tabuleiro[0][2]==1 e tabuleiro[1][1]==1 e tabuleiro[2][0]==1){
				V=1
			}
		
		retorne V
		}

		
	funcao inteiro Verificarvitoria2(){
		inteiro V=0
			//Vitorias por linhas
			se(tabuleiro[0][0]==2 e tabuleiro[0][1]==2 e tabuleiro[0][2]==2){
				V=2
			
			}senao se(tabuleiro[1][0]==2 e tabuleiro[1][1]==2 e tabuleiro[1][2]==2){
				V=2
				
				}
			senao se(tabuleiro[2][0]==2 e tabuleiro[2][1]==2 e tabuleiro[2][2]==2){
				V=2
				
				}

			//Vitorias por colunas
			senao se(tabuleiro[0][0]==2 e tabuleiro[1][0]==2 e tabuleiro[2][0]==2){
				V=2
				
				}
			senao se(tabuleiro[0][1]==2 e tabuleiro[1][1]==2 e tabuleiro[2][1]==2){
				V=2
			}
			senao se(tabuleiro[0][2]==2 e tabuleiro[1][2]==2 e tabuleiro[2][2]==2){
				V=2
			}

			//Vitorias Por diagonal
			senao se(tabuleiro[0][0]==2 e tabuleiro[1][1]==2 e tabuleiro[2][2]==2){
				V=2
			}
			senao se(tabuleiro[0][2]==2 e tabuleiro[1][1]==2 e tabuleiro[2][0]==2){
				V=2
			}
		
		retorne V
		}
	
	//Funcao para mostrar o placar
	funcao MostrarPlacar(){
		limpa()
		escreva("\n=== PLACAR ===")
		escreva("\nJogador 1: ", placar1)
		escreva("\nJogador 2: ", placar2, "\n")
	}

		
	funcao inicio()
	{
		//Decaração de variavel
		inteiro Escolha
		
		faca{
			//Chama função menu	
			Escolha=menuinicial()

			//Quanis opição escolida
			se(Escolha==1){
				//Chamar função jogar
				Jogar()
				
				}
				senao se(Escolha==2){
					//Mostrar placar
					MostrarPlacar()
					
					}senao{
						limpa()
						}
		}enquanto(Escolha!=3)
		
	}
}
