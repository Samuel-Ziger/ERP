package com.erp.model.enums;

/**
 * Enum que representa o status de um cliente no sistema
 */
public enum CustomerStatus {
    
    /**
     * Cliente ativo
     */
    ACTIVE("Ativo"),
    
    /**
     * Cliente inativo
     */
    INACTIVE("Inativo"),
    
    /**
     * Cliente bloqueado
     */
    BLOCKED("Bloqueado"),
    
    /**
     * Cliente pendente
     */
    PENDING("Pendente");

    private final String description;

    CustomerStatus(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

