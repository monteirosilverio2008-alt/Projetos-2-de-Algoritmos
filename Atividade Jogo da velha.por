programa
{
/*Gabriel Monteiro Silverio


O aluno deverá implementar o JOGO DA VELHA, usando os conceitos de:

- Função
- Matriz

O programa deve exibir um menu com as opções de 

1 - Jogar
	
2 - Ver placar de vencedores X e O

3 - Sair do programa
*/
	
funcao inteiro menuinicial(){
		
		inteiro R
		
		faca{
			
			escreva("\nJogar(1)")
		
			escreva("\nVer Placar de Vencedor (2)")
		
			escreva("\nSair do Jogo(3)\n:")	
			leia(R)
		
			}enquanto(R<1 ou R>3)
		
			retorne R
		
		}

	funcao Jogar(){
		
		inteiro tabuleiro[3][3],L=0,C=0,V=0
		
		 PreencherTabuleiro(tabuleiro)
		faca{ 
			se(V==0){
				faca{
					escreva("Digite uma linha (1 , 3):")
					leia(L)
					L--
		
					escreva("Digite uma Coluna (1 , 3) :")
					leia(C)
					C--
		
					}enquanto(L<0 ou L>2 ou C<0 ou C>2)
				}
			
			tabuleiro[L][C]=1
		
			EscrevaTabuleiro(tabuleiro)
			V=Verificarvitoria1(tabuleiro)

		
		



			se(V==0){
				faca{
					escreva("Digite uma linha (1 , 3):")
					leia(L)
					L--
		
					escreva("Digite uma Coluna (1 , 3) :")
					leia(C)
					C--
		
					}enquanto(L<0 ou L>2 ou C<0 ou C>2)
					
			tabuleiro[L][C]=2

			EscrevaTabuleiro(tabuleiro)
			V=Verificarvitoria2(tabuleiro)
			
			}
		}enquanto(V==0)
			se(V==1){
				escreva("\n\nVitoria do jogador 1")
				}senao{
					
					escreva("\n\nVitoria do jogador 2")
					
					}
			
		
			
		}
		
	funcao  PreencherTabuleiro(inteiro tabuleiro[][]){
		
		inteiro i,j
		
		para(i=0 ; i<3 ;i++){
			
			para(j=0 ; j<3 ;j++){
				
			tabuleiro[i][j]=0
			escreva(tabuleiro[i][j]," ")
			
				}
			escreva("\n")
			}
		
		}
		
	funcao EscrevaTabuleiro(inteiro tabuleiro[][]){
		
		inteiro i,j
		
		para(i=0 ; i<3 ;i++){
			
			para(j=0 ; j<3 ;j++){
				
				escreva(tabuleiro[i][j]," ")
			
				}
			escreva("\n")
			}
		
		
		}	
	funcao inteiro Verificarvitoria1(inteiro tabuleiro[][]){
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

			senao se(tabuleiro[0][2]==1 e tabuleiro[1][2]==1 e tabuleiro[2][2]==1){
				V=1
			}

			//Vitorias Por diagonal
			senao se(tabuleiro[1][1]==1 e tabuleiro[2][2]==1 e tabuleiro[0][0]==1){
				V=1
			}
			senao se(tabuleiro[1][1]==1 e tabuleiro[1][2]==1 e tabuleiro[2][0]==1){
				V=1
			}
		
		retorne V
		}

		
	funcao inteiro Verificarvitoria2(inteiro tabuleiro[][]){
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

			senao se(tabuleiro[0][2]==2 e tabuleiro[1][2]==2 e tabuleiro[2][2]==2){
				V=2
			}

			//Vitorias Por diagonal
			senao se(tabuleiro[1][1]==2 e tabuleiro[2][2]==2 e tabuleiro[0][0]==2){
				V=2
			}
			senao se(tabuleiro[1][1]==2 e tabuleiro[1][2]==2 e tabuleiro[2][0]==2){
				V=2
			}
		
		retorne V
		}
	


		
	funcao inicio()
	{
		inteiro Escolha
			
		Escolha=menuinicial()

		se(Escolha==1){
			Jogar()
			
			}
			senao se(Escolha==2){
				
				
				}senao{
					limpa()
					}
		
	}
}
