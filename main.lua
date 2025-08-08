return function(Settings)
    print("Script carregado com configurações:")
    print("JoinTeam:", Settings.JoinTeam)
    print("Translator:", Settings.Translator)

    -- Exemplo de ação
    if Settings.JoinTeam == "Pirates" then
        print("Entrando no time dos Piratas...")
        -- lógica para trocar de time aqui
    end
end
