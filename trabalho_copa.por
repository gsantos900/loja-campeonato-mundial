programa {
  funcao inicio() {
    

      // variaveis para preço dos protudos
      real pricecamisa
      real pricebone
      real pricebola 
      real resultbola
      real resultbone
      real resultcamisa
      pricecamisa = 350.00
      pricebola = 200.00
      pricebone = 80.00
      resultbola = 0.00
      resultbone = 0.00
      resultcamisa = 0.00
            
      // variaveis do controle dos menus
       inteiro opcao


      // variaveis para quantidade e calulo financeiro
      real descont
      real valorbr
      real valorfn
      descont = 0.00
      valorfn = 0.00


      //variaveis para controlar o estoque
      inteiro quantiacamisa, quantiabone, quantiabola, estoqcamisa, estoqbone, estoqbola
      estoqcamisa = 10
      estoqbone = 150
      estoqbola = 20        
       
   escreva("=== TORCEDOR, BEM-VINDO À LOJA OFICIAL DA COPA DO MUNDO DE 2026 ===\n")


   enquanto (opcao != 0 ) {


    escreva ("--- MENU DE PRODUTOS ---\n")
    escreva (" 1- Camisa oficial da seleção (estoque:", estoqcamisa)
    escreva (")- R$350,00\n")
    escreva (" 2- Boné tematico da copa (estoque:", estoqbone)
    escreva (")- R$80,00\n")
    escreva (" 3- Bola oficial do torneio (estoque:", estoqbola)
    escreva (")- R$200,00\n")
    escreva (" 0 - sair da seção \n")


    escreva (" escolha uma opção: \n")
    leia (opcao)


         escolha (opcao){


           caso 1:
           escreva (" quantas unidades deste item você deseja? \n")
          
           leia (quantiacamisa)
            se (quantiacamisa >=10){
            escreva ("quantia acima da disponível, selecione novamnete\n")
           }senao{
            escreva (quantiacamisa, " camisa(s) adicionada(s) ao carrinho\n ")
           }
           resultcamisa = quantiacamisa * pricecamisa
           estoqcamisa = estoqcamisa - quantiacamisa
          
           pare
          
           caso 2:
           escreva(" quantas unidades deste item você deseja? \n")   
          
           leia (quantiabone)


           se (quantiabone >=20){
            escreva ("quantia acima da disponível, selecione novamente\n")
           }senao{
            escreva (quantiabone, " boné(s) adicionado(s) ao carrinho\n")
           }
           resultbone = quantiabone * pricebone
           estoqbone = estoqbone - quantiabone
          
           pare


           caso 3:
           escreva (" quantas unidades deste item você deseja? \n")
           leia (quantiabola)  
           se (quantiacamisa >=10){
            escreva ("quantia acima da disponível, selecione novamente\n")
           }senao{
            escreva (quantiabola, " bola(s) adicionada(s) ao carrinho\n")
           }
          
          
           resultbola = quantiabola * pricebola
         
           estoqbola = estoqbola - quantiabola


          
           pare


           caso 0:
           escreva ("saindo da seção...")
           pare
          
           caso contrario:
           escreva ("opção invalida")
         }


   }


    limpa ()
     valorbr = resultbola + resultbone + resultcamisa
    escreva ("---forma de pagamento---\n")
    escreva ("*1- Pagamento via PIX (10%)\n")
    escreva ("*2- Cartão de crédito (valor normal)\n")
    leia (opcao)


         escolha (opcao){
          
           caso 1:
           escreva ("processando pagamento...")
           descont = valorbr / 10
           valorfn =  valorbr - descont
           pare
           caso 2:
           escreva ("processando pagamento")
           valorfn = valorbr
           pare










         }


   limpa ()
        
   escreva ("====================================\n")
   escreva ("## NOTA FISCAL - LOJA DA COPA OFC ##\n")
   escreva ("====================================\n")
   escreva ("##                                ##\n")
   escreva ("* valor bruto:R$", valorbr)
   escreva ("\n")
   escreva ("##                                ##\n")
   escreva ("* desconto aplicado:R$", descont)
   escreva ("\n")
   escreva ("##                                ##\n")
   escreva ("* valor final:R$", valorfn)
   escreva ("\n")
   escreva ("##                                ##\n")
   escreva ("====================================\n")







  }
}
