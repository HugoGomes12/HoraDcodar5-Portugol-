programa {
	
	// Variáveis Globais
	cadeia nome = ""
	real extrato_lista[100] 
	inteiro total_transacoes = 0
	inteiro senha_correta = 3589
	real saldo = 0.0

	funcao inicio() {
		escreva("=============== Bem vindo ao sistema bancario! ============== \n")
		escreva("\nQual é seu nome: ")
		leia(nome)

		escreva("\nOlá ", nome, ", é um prazer ter você por aqui! \n")
		menu_principal()
	}

	funcao menu_principal() {
		inteiro opcao

		escreva("\n======= MENU PRINCIPAL =======\n")
		escreva("1 ---> Saldo\n")
		escreva("2 ---> Extrato\n")
		escreva("3 ---> Saque\n")
		escreva("4 ---> Depósito\n")
		escreva("5 ---> Transferência\n")
		escreva("6 ---> Sair\n")
		escreva("=============================== \n")
		escreva("Escolha uma opção: ")
		leia(opcao)

		escolha (opcao) {
			caso 1:
				se (validar_senha()) {
					escreva("\nSeu saldo atual é de R$: ", saldo, "\n")
				}
				menu_principal()
				pare
			caso 2:
				se (validar_senha()) {
					exibir_extrato()
				}
				menu_principal()
				pare
			caso 3:
				se (validar_senha()) {
					saque()
				}
				menu_principal()
				pare
			caso 4:
				deposito()
				menu_principal()
				pare
			caso 5:
				se (validar_senha()) {
					transferencia()
				}
				menu_principal()
				pare
			caso 6:
				escreva("\n", nome, ", foi um prazer ter você aqui!\n")
				pare
			caso contrario:
				escreva("\nOpção inválida!\n")
				menu_principal()
		}
	}

	funcao logico validar_senha() {
		inteiro senha
		escreva("Informe a senha: ")
		leia(senha)

		se (senha == senha_correta) {
			retorne verdadeiro
		} senao {
			escreva("\nSenha incorreta! Operação cancelada.\n")
			retorne falso
		}
	}

	funcao exibir_extrato() {
		escreva("\n===== EXTRATO BANCÁRIO =====\n")
		se (total_transacoes == 0) {
			escreva("Nenhuma movimentação realizada.\n")
		} senao {
			para (inteiro i = 0; i < total_transacoes; i++) {
				escreva("Transação ", i+1, ": R$ ", extrato_lista[i], "\n")
			}
		}
	}

	funcao saque() {
		real valor
		escreva("\nValor para saque: R$ ")
		leia(valor)

		se (valor > 0 e valor <= saldo) {
			saldo = saldo - valor
			armazenar_extrato(-valor)
			escreva("Saque realizado com sucesso!\n")
		} senao {
			escreva("Saldo insuficiente ou valor inválido.\n")
		}
	}

	funcao deposito() {
		real valor
		escreva("\nValor para depósito: R$ ")
		leia(valor)

		se (valor > 0) {
			saldo = saldo + valor
			armazenar_extrato(valor)
			escreva("Depósito realizado!\n")
		} senao {
			escreva("Valor inválido.\n")
		}
	}

	funcao transferencia() {
		inteiro conta
		real valor
		escreva("Conta destino: ")
		leia(conta)
		escreva("Valor: R$ ")
		leia(valor)

		se (valor > 0 e valor <= saldo) {
			saldo = saldo - valor
			armazenar_extrato(-valor)
			escreva("Transferência para conta ", conta, " concluída.\n")
		} senao {
			escreva("Erro na transferência.\n")
		}
	}

	funcao armazenar_extrato(real v) {
		se (total_transacoes < 100) {
			extrato_lista[total_transacoes] = v
			total_transacoes++
		}
	}
}