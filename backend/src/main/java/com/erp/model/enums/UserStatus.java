package com.erp.model.enums;

/**
 * Enum que representa o status de um usuário no sistema
 */
public enum UserStatus {
    
    /**
     * Usuário ativo e pode acessar o sistema
     */
    ACTIVE("Ativo"),
    
    /**
     * Usuário inativo e não pode acessar o sistema
     */
    INACTIVE("Inativo"),
    
    /**
     * Usuário bloqueado temporariamente
     */
    BLOCKED("Bloqueado"),
    
    /**
     * Usuário pendente de ativação
     */
    PENDING("Pendente");

    private final String description;

    UserStatus(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

