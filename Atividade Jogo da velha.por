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

	funcao inteiro MenuInicial(){
		//Decaração de variavel
		inteiro R
		
		faca{
			//Opção 
			escreva("\nJogar(1)")
		
			escreva("\nVer Placar de Vencedor (2)")
		
			escreva("\nSair do Jogo(3)\n:")
				
			leia(R)
			
			}enquanto(R<1 ou R>3)//Se não digita as opção
		
			retorne R
		
		}

	funcao inteiro Jogar(){
		
		//Decaração de variaveis
		inteiro tabuleiro[3][3],L=0,C=0,V=0
		

		//Mostra o Vogo da velha
		 PreencherTabuleiro(tabuleiro)
		 
		 EscrevaTabuleiro(tabuleiro)
		 
		faca{
			
			//Da para coloca em uma fução separada
			T++
			se(V==0){//Para jogado 1 não joga se o jogado 2 vese
				faca{
					//Para ele digita quan linha ele vai marca
					escreva("Digite uma linha (1 , 3):")
					leia(L)
					
					//Para fica deacodo com os os padão das matriz
					L--

					//Para ele digita quan colinha ele vai marca
					escreva("Digite uma Coluna (1 , 3) :")
					leia(C)
					
					//Para fica deacodo com os os padão das matriz
					C--
		
					}enquanto(L<0 ou L>2 ou C<0 ou C>2 ou tabuleiro[L][C] !=0 )
					//Ser digita asima do 3 ou meno que 1 ou elemntro estive peenchido
				}
			//Para registar na matriz
			
			tabuleiro[L][C]=1
			
			//Para simpa a tela
			limpa()
			
			//Para escreve na tela
			EscrevaTabuleiro(tabuleiro)

			//Para ve se e vitoria do jogado 1
			V=Verificarvitoria1(tabuleiro,L,C)
			
			
		


			T++
			se(V==0 ){//Para jogado 2 não joga se o jogado 1 vese
				faca{

					//Para ele digita quan linha ele vai marca
					escreva("Digite uma linha (1 , 3):")
					leia(L)
					
					//Para fica deacodo com os os padão das matriz
					L--

					//Para ele digita quan colinha ele vai marca
					escreva("Digite uma Coluna (1 , 3) :")
					leia(C)
					
					//Para fica deacodo com os os padão das matriz
					C--
		
					}enquanto(L<0 ou L>2 ou C<0 ou C>2  ou tabuleiro[L][C] !=0)//Ser digita asima do 3 ou meno que 1

			//Para regita na matiz
			tabuleiro[L][C]=2
			
			//Para simpa a tela
			limpa()
			
			//Para escreve na tela
			EscrevaTabuleiro(tabuleiro)

			//Para ve se e vitoria do jogado 2
			V=Verificarvitoria2(tabuleiro,L,C)
			
			}
		
	
		
		
			
		}enquanto(V==0)//PAra continua se de imprate
		
			se(V==1){

				//Mostra que o vensedo foi jogado 1
				escreva("\n\nVitoria do jogador 1")
				retorne V
				}senao{
				//Mostra que o vensedo foi jogado 2	
				escreva("\n\nVitoria do jogador 2")
				retorne V
					}
			
		
			
		}
	//Para peenche toda com 0
	funcao  PreencherTabuleiro(inteiro tabuleiro[][]){
		
		//Varial para controle de peemchimeto de matiz
		inteiro i,j

		
		para(i=0 ; i<3 ;i++){
			
			para(j=0 ; j<3 ;j++){
			//Para coloca os lemehtos na lilha e colinas	
			tabuleiro[i][j]=0
			
			
				}
			
			}
		
		}
		
	funcao EscrevaTabuleiro(inteiro tabuleiro[][]){
		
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
	funcao inteiro Verificarvitoria1(inteiro tabuleiro[][],inteiro L ,inteiro C){
		inteiro V=0
			//Vitorias por linhas
			se(tabuleiro[L][0]==1 e tabuleiro[L][1]==1 e tabuleiro[L][2]==1){
				V=1
			
			}

			//Vitorias por colunas
			senao se(tabuleiro[0][C]==1 e tabuleiro[1][C]==1 e tabuleiro[2][C]==1){
				V=1
				
				}

			//Vitorias Por diagonal
			senao se(tabuleiro[1][1]==1 e tabuleiro[2][2]==1 e tabuleiro[0][0]==1){
				V=1
			}
			senao se(tabuleiro[0][2]==1 e tabuleiro[1][1]==1 e tabuleiro[2][0]==1){
				V=1
			}
		
		retorne V
		}

		
	funcao inteiro Verificarvitoria2(inteiro tabuleiro[][],inteiro L,inteiro C){
		inteiro V=0
			//Vitorias por linhas
			se(tabuleiro[L][0]==2 e tabuleiro[L][1]==2 e tabuleiro[L][2]==2){
				V=2
			}
			//Vitorias por colunas
			senao se(tabuleiro[0][C]==2 e tabuleiro[1][C]==2 e tabuleiro[2][C]==2){
				V=2
				
				}
			//Vitorias Por diagonal
			senao se(tabuleiro[1][1]==2 e tabuleiro[2][2]==2 e tabuleiro[0][0]==2){
				V=2
			}
			senao se(tabuleiro[0][2]==2 e tabuleiro[1][1]==2 e tabuleiro[2][0]==2){
				V=2
			}
		
		retorne V
		}
		
	funcao PlacaVirtoria(inteiro vitoria1,inteiro vitoria2){
		
		limpa()
		escreva("\nTotal de vitoria do jogador 1: vitorias")
		escreva("\nTotal de vitoria do jogador 2: vitorias")
		
		}


		
	funcao inicio()
	{
		//Decaração de variavel
		inteiro Escolha,Vitoria,V1=0,V2=0
		//Chama função menu	
		
		
		faca{
			Escolha=MenuInicial()
			//Quanis opição escolida
			se(Escolha==1){
				//Chamar função jogar
				Vitoria=Jogar()
				se(Vitoria==1){
					V1++
				
					}senao{
						V2++
					
						}
			
				}
		
				senao se(Escolha==2){
				
					PlacaVirtoria(V1,V2)
					escreva("\n")
				}
				
		}enquanto(Escolha==1 ou Escolha==2)
		
	}
}
