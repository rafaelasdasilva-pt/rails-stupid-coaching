class QuestionsController < ApplicationController
  # o método fica vazio porque não escrevemos lógica dentro dele;
  # a página /ask serve apenas para mostrar o formulário
  def ask
  end

  def answer
    @question = params[:question] # Lemos a pergunta da "mala" (URL)
    if @question == "I am going to work"
      @answer = "Great!"
    elsif @question.end_with?("?")
      @answer = "Silly question, get dressed and go to work!"
    else
      @answer = "I don't care, get dressed and go to work!"
    end
  end
end
