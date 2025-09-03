package com.erp.model.enums;

/**
 * Enum que representa os diferentes tipos de perfil de usuário no sistema
 */
public enum UserRole {
    
    /**
     * Administrador - acesso total ao sistema
     */
    ADMIN("Administrador"),
    
    /**
     * Gerente - acesso gerencial com algumas restrições
     */
    MANAGER("Gerente"),
    
    /**
     * Usuário comum - acesso limitado
     */
    USER("Usuário"),
    
    /**
     * Vendedor - acesso específico para vendas
     */
    SALES("Vendedor"),
    
    /**
     * Financeiro - acesso específico para área financeira
     */
    FINANCIAL("Financeiro"),
    
    /**
     * Estoque - acesso específico para controle de estoque
     */
    INVENTORY("Estoque");

    private final String description;

    UserRole(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

